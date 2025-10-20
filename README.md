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

<img width="812" height="582" alt="Screenshot 2025-10-20 133919" src="https://github.com/user-attachments/assets/aeeb80ae-16f1-46a9-b1a6-0f00a1818d95" />

-----------------------------------------------------------------------------------------------------------------------------------------------------------

<img width="1138" height="460" alt="Screenshot 2025-10-20 193957" src="https://github.com/user-attachments/assets/71b8d845-cda2-4717-b8b5-693918e890ba" />

-----------------------------------------------------------------------------------------------------------------------------------------------------------


<img width="600" height="206" alt="Screenshot 2025-10-20 194023" src="https://github.com/user-attachments/assets/4a321f78-373a-4085-83f9-23a05cc116f3" />

-----------------------------------------------------------------------------------------------------------------------------------------------------------


<img width="469" height="75" alt="Screenshot 2025-10-20 194045" src="https://github.com/user-attachments/assets/7d727817-e77d-478d-bb39-32a73661ab70" />

-----------------------------------------------------------------------------------------------------------------------------------------------------------


<img width="500" height="93" alt="Screenshot 2025-10-20 194049" src="https://github.com/user-attachments/assets/c07982d4-803a-435d-bf4b-07238ac4d25a" />

-----------------------------------------------------------------------------------------------------------------------------------------------------------


<img width="1132" height="97" alt="Screenshot 2025-10-20 194225" src="https://github.com/user-attachments/assets/e1f23da8-dd74-40c8-b78d-743427eec62e" />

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

