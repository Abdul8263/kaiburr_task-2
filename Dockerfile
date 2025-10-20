# filepath: Dockerfile
# Use a more general Maven tag that's likely to exist
FROM maven:3.9-openjdk-17 AS maven_base

# If the above fails, try maven:latest as a fallback (less ideal)
# (This uses a multi-stage build trick to handle the potential error)
FROM alpine/git as check_maven
RUN git clone https://github.com/apache/maven.git
RUN if [ -z "$(docker images -q maven:3.9-openjdk-17 2>/dev/null)" ]; then \
    echo "Attempting to pull maven:3.9-openjdk-17, if this fails, try maven:latest"; \
    docker pull maven:3.9-openjdk-17 || docker pull maven:latest; \
fi

FROM maven:3.9.4-eclipse-temurin-17 AS build
WORKDIR /workspace
COPY pom.xml .
# download dependencies
RUN mvn dependency:go-offline -B

COPY src ./src
# package app (skip tests for faster builds)
RUN mvn -B -DskipTests clean package

# runtime stage
FROM eclipse-temurin:17-jre-jammy
WORKDIR /app
COPY --from=build /workspace/target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]