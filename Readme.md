SimpleTimeService

SimpleTimeService is a small Node.js microservice that returns the current timestamp and the IP address of the caller.
It is packaged as a lightweight Docker container and is designed to run as a non-root user, following container security best practices.

This project is intentionally minimal and easy to use, so that anyone on the team can build and run it without prior knowledge of the codebase.

📌 Features

Returns a JSON response with:

Current UTC timestamp

Client IP address

Includes a /health endpoint for readiness and basic monitoring

Packaged in a small Alpine-based Docker image

Runs as a non-root user inside the container

Simple, readable code — ideal for onboarding and demonstrations

1. Prerequisites

The only required tool to build and run the service is Docker.

Install Docker Desktop here:
https://docs.docker.com/get-docker/

Note: Node.js is not required unless you want to run the service locally outside of Docker.

2. How to Build and Run the Container

The acceptance criteria require:

docker build must be the ONLY command needed to build the container
docker run must be the ONLY command needed to run the container
The container must run and stay running

This project meets those requirements.

Step 1 — Build the image

Run this in the project root:

docker build -t <your-dockerhub-username>/simple-timeservice:latest .


Example:

docker build -t avsky212/simple-timeservice:latest .

Step 2 — Run the container
docker run --rm -p 3000:3000 <your-dockerhub-username>/simple-timeservice:latest


The container will start, stay running, and expose the application on port 3000.

3. Testing the Application

Once the container is running:

Main endpoint
curl http://localhost:3000/


Example output:

{
  "timestamp": "2025-01-16T13:20:00.000Z",
  "ip": "::1"
}

Health endpoint
curl http://localhost:3000/health


Output:

{ "status": "healthy" }

4. Project Structure
SimpleTimeService/
│
├── K8s/
│   ├── deployment.yaml
│   ├── service.yaml
│
├── server.js
├── package.json
├── package-lock.json
├── Dockerfile
├── .dockerignore
└── README.md

5. Dockerfile Notes

This project uses a very small node:18-alpine base image.
The container:

Installs only production dependencies

Does not include unnecessary files (via .dockerignore)

Creates a dedicated user (appuser)

Runs the service as non-root, which is mandatory for this assignment

Example snippet:

RUN addgroup -S appgroup && adduser -S appuser -G appgroup
USER appuser


This ensures the application runs safely inside its container.

6. Kubernetes Deployment (Optional)

If you want to deploy SimpleTimeService into a Kubernetes cluster, manifests are provided in the K8s/ folder.

Deploy the application:

kubectl apply -f K8s/deployment.yaml
kubectl apply -f K8s/service.yaml


Port-forward to access locally:

kubectl port-forward svc/simple-timeservice 8080:80
curl http://localhost:8080/