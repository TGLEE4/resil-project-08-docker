# Project 8 -- Docker

## Overview

This project introduces Docker by packaging a simple Python web application into a Docker image and running it as a Docker container.

The purpose of this project was to understand the basic container workflow before moving into Kubernetes, Amazon EKS, CI/CD pipelines, and production container deployments.

The project followed this flow:

```text
Application code
↓
Dockerfile
↓
Docker image
↓
Docker container
↓
Local test
↓
Container cleanup
```

This project did not create AWS infrastructure. Instead, it focused on the local Docker foundation that cloud engineers need before deploying containers to AWS services such as Amazon ECS, Amazon EKS, and container-based CI/CD pipelines.

## Goals

The goals of this project were to:

| Goal                        | Description                                                          |
| --------------------------- | -------------------------------------------------------------------- |
| Learn Docker fundamentals   | Understand the difference between a Dockerfile, image, and container |
| Create a simple application | Build a small Python HTTP server that can run inside a container     |
| Write a Dockerfile          | Define the container image build instructions                        |
| Build a Docker image        | Package the app and runtime into a reusable image                    |
| Run a Docker container      | Start a running instance of the image                                |
| Test the container locally  | Use `curl` to confirm the app responds over HTTP                     |
| Practice cleanup            | Stop and remove the test container after validation                  |
| Document the project        | Create an employer-readable README explaining the workflow           |

## Tools & Environment

| Tool                    | Purpose                                       |
| ----------------------- | --------------------------------------------- |
| WSL2 Ubuntu 24.04.4 LTS | Linux environment used for development        |
| VS Code                 | Code editor opened from WSL using `code .`    |
| Docker Engine           | Builds Docker images and runs containers      |
| Python 3.12             | Runtime used inside the Docker image          |
| Git                     | Version control for tracking project changes  |
| GitHub CLI              | Used to create and push the GitHub repository |
| curl                    | Used to test the running container            |

## Architecture

```text
curl or browser
↓
localhost:8080
↓
Docker port mapping
↓
Container port 8080
↓
Python HTTP server
↓
Text response
```

The application runs inside a Docker container and listens on port `8080`.

The local machine also uses port `8080`.

Docker connects the two using port mapping:

```text
Host port 8080
↓
Container port 8080
```

This allows a request sent to:

```text
http://localhost:8080
```

to reach the Python application running inside the container.

## Infrastructure Built

This project did not provision cloud infrastructure.

It created local Docker resources:

| Resource           | Description                                                |
| ------------------ | ---------------------------------------------------------- |
| `app.py`           | Simple Python HTTP server                                  |
| `Dockerfile`       | Instructions for building the Docker image                 |
| Docker image       | Packaged version of the Python app                         |
| Docker container   | Running instance of the image                              |
| Local port mapping | Connection from local port `8080` to container port `8080` |

## File Structure

```text
resil-project-08-docker/
├── .gitignore
├── app.py
├── Dockerfile
└── README.md
```

## Step by Step -- What I Did and Why

### Step 1 -- Created the project folder

I created a dedicated folder for Project 8:

```bash
cd ~/resil-roadmap
mkdir resil-project-08-docker
cd resil-project-08-docker
code .
```

This kept the Docker project separate from the other AWS Cloud Computing Project Roadmap projects.

A dedicated folder matters because each project in the roadmap is designed to become its own GitHub repository.

### Step 2 -- Created `.gitignore`

I created `.gitignore` before initializing Git.

```gitignore
.terraform/
terraform.tfstate
terraform.tfstate.backup
*.tfvars
*.pem
lambda.zip
response.json
```

Even though this Docker project does not use Terraform, I kept the standard roadmap `.gitignore` pattern.

This helps prevent sensitive files, local state files, private keys, packaged Lambda files, and test output files from being committed accidentally.

### Step 3 -- Initialized Git

I initialized Git in the project folder:

```bash
git init
```

Then I checked the repository status:

```bash
git status
```

Git is version control. It tracks changes to project files over time.

Version control matters in cloud engineering because infrastructure code, Dockerfiles, scripts, documentation, and deployment configuration should be tracked, reviewed, and stored in a repository.

### Step 4 -- Created the Python application

I created a file named:

```text
app.py
```

The application code was:

```python
from http.server import BaseHTTPRequestHandler, HTTPServer


class SimpleHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.send_header("Content-type", "text/plain")
        self.end_headers()
        self.wfile.write(b"Hello from Project 8 Docker")


server = HTTPServer(("0.0.0.0", 8080), SimpleHandler)
print("Server running on port 8080")
server.serve_forever()
```

This Python app starts a small HTTP server on port `8080`.

When it receives a GET request, it returns:

```text
Hello from Project 8 Docker
```

This app was intentionally simple because the goal of the project was to learn Docker, not to build a full production web framework.

### Step 5 -- Created the Dockerfile

I created a file named:

```text
Dockerfile
```

The Dockerfile contained:

```dockerfile
FROM python:3.12-slim

WORKDIR /app

COPY app.py .

EXPOSE 8080

CMD ["python", "app.py"]
```

Each line has a specific purpose:

| Dockerfile Instruction     | Purpose                                                     |
| -------------------------- | ----------------------------------------------------------- |
| `FROM python:3.12-slim`    | Starts from a small official Python image                   |
| `WORKDIR /app`             | Sets `/app` as the working directory inside the image       |
| `COPY app.py .`            | Copies the Python app into the image                        |
| `EXPOSE 8080`              | Documents that the containerized app listens on port `8080` |
| `CMD ["python", "app.py"]` | Runs the Python app when the container starts               |

The Dockerfile acts like a blueprint.

It tells Docker how to package the application, what runtime to use, where to place the app, what port the app uses, and what command should start the app.

### Step 6 -- Installed and verified Docker

When I first tried to run Docker, the system returned:

```text
Command 'docker' not found
```

This showed that Docker was not installed in the WSL Ubuntu environment yet.

I installed Docker Engine and then verified the installation with:

```bash
docker --version
```

Next, I started the Docker service:

```bash
sudo service docker start
```

Then I checked the Docker service status:

```bash
sudo service docker status
```

The service showed that Docker was running.

### Step 7 -- Tested Docker with `hello-world`

I tested the Docker installation with:

```bash
sudo docker run hello-world
```

Docker pulled the `hello-world` image and ran a test container.

The successful output confirmed that:

```text
Docker CLI
↓
Docker daemon
↓
Docker Hub
↓
hello-world image
↓
test container
↓
terminal output
```

were working correctly.

This verified that Docker was ready before building the project image.

### Step 8 -- Built the Docker image

I built the Docker image with:

```bash
sudo docker build -t resil-project-08-docker .
```

This command told Docker to read the `Dockerfile` in the current directory and build an image named:

```text
resil-project-08-docker
```

The `-t` option assigned a tag, or readable name, to the image.

The `.` told Docker to use the current project folder as the build context.

After the build, I verified the image existed with:

```bash
sudo docker images
```

The image appeared as:

```text
resil-project-08-docker:latest
```

This confirmed that the Docker image was created successfully.

### Step 9 -- Ran the Docker container

I ran a container from the image:

```bash
sudo docker run -d -p 8080:8080 --name resil-docker-app resil-project-08-docker
```

This command started the application in the background.

| Option                    | Meaning                                         |
| ------------------------- | ----------------------------------------------- |
| `docker run`              | Starts a new container from an image            |
| `-d`                      | Runs the container in detached mode             |
| `-p 8080:8080`            | Maps local port `8080` to container port `8080` |
| `--name resil-docker-app` | Gives the container a readable name             |
| `resil-project-08-docker` | Uses the image that was built earlier           |

The container name made it easier to stop and remove the container later.

### Step 10 -- Tested the running container

I tested the container with:

```bash
curl http://localhost:8080
```

The response was:

```text
Hello from Project 8 Docker
```

This confirmed that the app was running successfully inside the container and responding through the mapped local port.

This step proved that the full Docker workflow worked:

```text
Dockerfile
↓
Docker image
↓
Docker container
↓
HTTP request
↓
Application response
```

### Step 11 -- Stopped and removed the test container

After testing, I stopped the container:

```bash
sudo docker stop resil-docker-app
```

Then I removed the stopped container:

```bash
sudo docker rm resil-docker-app
```

Finally, I verified container state with:

```bash
sudo docker ps -a
```

Cleaning up matters because test containers can keep using ports, consume resources, and create confusion during future testing.

## Tradeoff 1 -- Simple Python HTTP server vs full web framework

### What this means

A production-style project could use a web framework such as Flask, FastAPI, or Django.

This project used Python's built-in HTTP server classes instead.

### What I chose

I chose a simple Python HTTP server.

### Why

The purpose of this project was to learn Docker fundamentals.

Using a full framework would add extra dependencies and distract from the main goal.

### The tradeoff

This kept the project simple and focused, but the app is not structured like a production web service.

The benefit is that the Docker concepts are easier to see clearly.

## Tradeoff 2 -- Local Docker project vs AWS deployment

### What this means

Docker containers can run locally or in cloud services such as Amazon ECS, Amazon EKS, or Kubernetes clusters.

This project ran the container locally.

### What I chose

I chose to keep the first Docker project local.

### Why

Before deploying containers to AWS, I needed to understand the local container lifecycle:

```text
Build
↓
Run
↓
Test
↓
Stop
↓
Remove
```

### The tradeoff

This project does not yet show a cloud-hosted container deployment.

However, it builds the foundation needed for later projects involving Kubernetes, EKS, and CI/CD pipelines.

## Tradeoff 3 -- Using `sudo docker` vs configuring Docker user permissions

### What this means

Docker commands can be run with `sudo`, or the user can be added to the Docker group to run Docker without `sudo`.

### What I chose

I used `sudo docker` during this project.

### Why

Using `sudo` worked immediately and allowed me to focus on learning Docker images and containers first.

### The tradeoff

Using `sudo` is simple for a beginner lab, but long term it is more convenient to configure Docker permissions properly.

This can be improved later by adding the user to the Docker group and restarting the WSL session.

## Lessons Learned

| Concept          | Lesson                                                                  |
| ---------------- | ----------------------------------------------------------------------- |
| Dockerfile       | A Dockerfile defines how an image is built                              |
| Docker image     | An image is a reusable packaged version of an application               |
| Docker container | A container is a running instance of an image                           |
| Build context    | The `.` in `docker build` tells Docker to use the current folder        |
| Port mapping     | `-p 8080:8080` connects the local machine to the container              |
| Docker daemon    | Docker needs the background service running before containers can start |
| Docker Hub       | Docker can pull public images such as `hello-world`                     |
| Cleanup          | Test containers should be stopped and removed after use                 |
| Version control  | Git tracks project changes and supports professional cloud workflows    |

## How to Deploy

Start from the project folder:

```bash
cd ~/resil-roadmap/resil-project-08-docker
```

Start Docker if it is not already running:

```bash
sudo service docker start
```

Build the Docker image:

```bash
sudo docker build -t resil-project-08-docker .
```

Run the container:

```bash
sudo docker run -d -p 8080:8080 --name resil-docker-app resil-project-08-docker
```

## How to Test

Test the running container with:

```bash
curl http://localhost:8080
```

Expected response:

```text
Hello from Project 8 Docker
```

You can also check running containers with:

```bash
sudo docker ps
```

## How to Destroy

Stop the running container:

```bash
sudo docker stop resil-docker-app
```

Remove the stopped container:

```bash
sudo docker rm resil-docker-app
```

Optional: remove the Docker image:

```bash
sudo docker rmi resil-project-08-docker
```

Check all containers:

```bash
sudo docker ps -a
```

Check Docker images:

```bash
sudo docker images
```

## What This Project Demonstrates to Employers

This project demonstrates that I can:

| Skill                       | Demonstrated By                                     |
| --------------------------- | --------------------------------------------------- |
| Use Docker                  | Built and ran a containerized application           |
| Write Dockerfiles           | Created a Dockerfile from scratch                   |
| Understand container basics | Explained images, containers, and port mapping      |
| Build images                | Used `docker build` to package an application       |
| Run containers              | Used `docker run` to start the application          |
| Test services locally       | Used `curl` to verify the app response              |
| Clean up resources          | Stopped and removed the test container              |
| Use version control         | Initialized Git and prepared the project for GitHub |
| Document technical work     | Created a clear README for employer review          |

## Final Project Summary

Project 8 introduced Docker by containerizing a simple Python web application.

The project started with a basic Python HTTP server, then added a Dockerfile to define the image build process. Docker was installed and verified inside WSL Ubuntu, the project image was built, and a container was started from that image.

The running container was tested locally with `curl`, confirming that requests to `localhost:8080` reached the Python application inside the container.

This project is an important milestone in the AWS Cloud Computing Project Roadmap because Docker is the foundation for modern cloud deployment workflows, including Kubernetes, Amazon EKS, CI/CD pipelines, and production container platforms.
