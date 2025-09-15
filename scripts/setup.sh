#!/bin/bash

# Jenkins Docker Setup Script
# This script installs Jenkins, Docker, and configures them to work together.

set -e # Exit on any error

echo "Starting Jenkins and Docker setup..."

# Update the package list
echo "Updating package list..."
sudo apt update -y

# Install OpenJDK 21 and Fontconfig (required for Jenkins)
echo "Installing Java 21 and dependencies..."
sudo apt install -y fontconfig openjdk-21-jre

# Verify Java installation
echo "Java version:"
java -version

# Add Jenkins repository key and source
echo "Adding Jenkins repository..."
sudo wget -O /usr/share/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian/jenkins.io-2023.key
echo "deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc]" \
  https://pkg.jenkins.io/debian binary/ | sudo tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null

# Update package list again to include Jenkins repo
sudo apt-get update -y

# Install Jenkins
echo "Installing Jenkins..."
sudo apt-get install -y jenkins

# Install Docker
echo "Installing Docker..."
sudo apt install -y docker.io

# Add the 'jenkins' user to the 'docker' group
echo "Adding Jenkins user to Docker group..."
sudo usermod -aG docker jenkins

# Start and enable services
echo "Starting and enabling services..."
sudo systemctl enable jenkins
sudo systemctl start jenkins
sudo systemctl enable docker
sudo systemctl start docker

# Print initial admin password
echo "Setup complete!"
echo "#############################################"
echo "Jenkins Initial Admin Password:"
sudo cat /var/lib/jenkins/secrets/initialAdminPassword
echo "#############################################"
echo "Access Jenkins at: http://$(curl -s ifconfig.me):8080"
