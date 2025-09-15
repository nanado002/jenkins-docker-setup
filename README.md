# Jenkins Server with Docker Integration

This project automates the setup of a Jenkins CI/CD server on Ubuntu 24.04 LTS with full Docker integration, allowing Jenkins to run build steps inside Docker containers.

## Features

- **Jenkins 2.527**: Latest stable Jenkins LTS version.
- **Java 21**: OpenJDK 21 runtime environment.
- **Docker Engine**: For containerized build environments.
- **Pre-configured Permissions**: Jenkins user added to the `docker` group.
- **Example Pipeline**: A sample Jenkinsfile demonstrating multi-container builds.

## Prerequisites

- Ubuntu 24.04 LTS Server
- sudo privileges

## Quick Start

1.  Clone this repository to your server.
2.  Make the setup script executable and run it:
    ```bash
    chmod +x scripts/setup.sh
    sudo ./scripts/setup.sh
    ```
3.  Access Jenkins on `http://<your-server-ip>:8080`.
4.  Retrieve the initial admin password:
    ```bash
    sudo cat /var/lib/jenkins/secrets/initialAdminPassword
    ```

## Project Structure

- `scripts/setup.sh`: Main installation and configuration script.
- `Jenkinsfile`: Example pipeline using Maven, Node.js, and MySQL containers.
- `docs/troubleshooting.md`: Common issues and their solutions.

## Usage

After setup, you can use the provided `Jenkinsfile` in a pipeline job to test the environment. It will:
- Run a Maven build in a `maven:3.8.1-adoptopenjdk-11` container.
- Run a Node.js command in a `node:16-alpine` container.
- Start a MySQL database container.

## Verification

To verify Docker is working for the Jenkins user:
```bash
sudo su - jenkins
docker run --rm hello-world
