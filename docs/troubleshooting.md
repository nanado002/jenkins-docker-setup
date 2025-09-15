# Re-add the user to the group
sudo usermod -aG docker jenkins

# Restart Jenkins to apply group changes
sudo systemctl restart jenkins

# Alternatively, restart the entire system (if needed)
sudo reboot# Troubleshooting Guide

## Common Issues

### 1. "Address already in use" error on Jenkins startup
**Cause:** Port 8080 is already occupied by another process.
**Solution:**
```bash
# Find the process using port 8080
sudo lsof -i :8080
# Kill the process or change Jenkins port in /etc/default/jenkins
sudo systemctl stop jenkins
sudo nano /etc/default/jenkins # Change HTTP_PORT=8080 to another port
sudo systemctl start jenkins

# Re-add the user to the group
sudo usermod -aG docker jenkins

# Restart Jenkins to apply group changes
sudo systemctl restart jenkins

# Alternatively, restart the entire system (if needed)
sudo reboot


# Check Docker daemon is running
sudo systemctl status docker

# Test Docker network connectivity
docker run --rm alpine ping -c 4 google.com

# Login to Docker Hub if using private images
docker login


**Save and exit:** Press `Ctrl + X`, then `Y`, then `Enter`

## Step 6: Verify Your File Structure

```bash
# Check your final file structure
find . -type f -name "*.md" -o -name "*.sh" -o -name "Jenkinsfile"

# You should see:
# ./README.md
# ./scripts/setup.sh
# ./Jenkinsfile
# ./docs/troubleshooting.md

# Make the setup script executable
chmod +x scripts/setup.sh

# Verify the script is executable
ls -la scripts/setup.sh


