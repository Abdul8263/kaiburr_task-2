# Task Manager Application

## Overview
The Task Manager application is a Spring Boot-based application that allows users to manage tasks efficiently. It provides functionalities to create, read, update, and delete tasks, along with tracking their execution details.

## Features
- Create, retrieve, update, and delete tasks.
- Manage task execution details.
- Simple RESTful API for task management.

## Technologies Used
- Java
- Spring Boot
- Maven
- JPA (Java Persistence API)
- Logback for logging

## Project Structure
```
task-manager
├── pom.xml
├── src
│   └── main
│       ├── java
│       │   └── com
│       │       └── example
│       │           └── taskmanager
│       │               ├── TaskManagerApplication.java
│       │               ├── controller
│       │               │   └── TaskController.java
│       │               ├── service
│       │               │   └── TaskService.java
│       │               ├── model
│       │               │   ├── Task.java
│       │               │   └── TaskExecution.java
│       │               └── repository
│       │                   └── TaskRepository.java
│       └── resources
│           ├── application.properties
│           └── logback.xml
└── README.md
```

## Setup Instructions
1. Clone the repository:
   ```
   git clone <repository-url>
   ```
2. Navigate to the project directory:
   ```
   cd task-manager
   ```
3. Build the project using Maven:
   ```
   mvn clean install
   ```
4. Run the application:
   ```
   mvn spring-boot:run
   ```

## Running in Kubernetes (quick guide)

1. Build image:
   ```
   docker build -t task-manager:latest .
   ```

2. Apply manifests (example using kind/minikube/Docker Desktop):
   ```
   kubectl apply -f k8s/mongo-deployment.yaml
   kubectl apply -f k8s/rbac.yaml
   kubectl apply -f k8s/app-deployment.yaml
   ```

3. The application reads Mongo connection from the environment variable `MONGO_URI`.
   - The default in the manifests is `mongodb://mongodb:27017/taskdb`.
   - Locally you can override: `export MONGO_URI="mongodb://<host>:27017/taskdb"`

4. Verify pods and services:
   ```
   kubectl get pods
   kubectl get svc
   ```

5. Example curl to check endpoints (assumes NodePort 30080 from k8s/app-deployment.yaml):
   - Create task:
     ```
     curl -s -X POST http://localhost:30080/tasks -H "Content-Type: application/json" -d '{"name":"Print Hello","owner":"John","command":"echo Hello"}'
     ```
   - Get all tasks:
     ```
     curl -s http://localhost:30080/tasks
     ```
   - Execute a task (PUT TaskExecution): (replace <id> with task id)
     ```
     curl -s -X PUT http://localhost:30080/tasks/<id>/execute
     ```

6. Persistent volume: `k8s/mongo-deployment.yaml` creates a PVC so Mongo data persists across pod restarts.

## Usage
- The application exposes a RESTful API for managing tasks.
- Use tools like Postman or curl to interact with the API endpoints.

## Contributing
Contributions are welcome! Please submit a pull request or open an issue for any enhancements or bug fixes.

## License
This project is licensed under the MIT License.
Workspace
(rerun without)
Collecting workspace information

Suggested fixes: improve pod timeout/log handling, always try to clean up the pod, and let the app read Mongo URI from env (so k8s manifests work).
Modified files below.

4-backtick Java block with changes to TaskExecutionController.java (only the try/catch portion replaced):

4-backtick properties block to allow Mongo URI from env (change src/main/resources/application.properties):

4-backtick Markdown block updating README.md with deployment / testing instructions (append/update relevant sections):

