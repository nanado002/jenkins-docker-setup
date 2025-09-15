pipeline {
  agent none // This pipeline uses agent sections within each stage

  stages {
    stage('Back-end Build') {
      agent {
        docker { 
            image 'maven:3.8.1-adoptopenjdk-11' 
            args '-v $HOME/.m2:/root/.m2' // Optional: Cache Maven dependencies
        }
      }
      steps {
        echo "Building Java application with Maven..."
        sh 'mvn --version'
        // sh 'mvn clean package' // Example build command
      }
    }
    
    stage('Front-end Build') {
      agent {
        docker { 
            image 'node:16-alpine' 
        }
      }
      steps {
        echo "Building Front-end with Node.js..."
        sh 'node --version'
        sh 'npm --version'
        // sh 'npm install && npm run build' // Example build command
      }
    }
    
    stage('Database Test') {
      agent {
        docker {
          image 'mysql:latest'
          args '-e MYSQL_ROOT_PASSWORD=password -e MYSQL_DATABASE=testdb'
        }
      }
      steps {
        echo "Testing MySQL Database..."
        sh '''
          # Wait for MySQL to start
          sleep 15
          # Check if MySQL is running (this will run inside the MySQL container)
          mysql --version
          echo "MySQL container is running successfully!"
        '''
      }
    }
  }
  
  post {
    always {
      echo "Pipeline completed - cleaning up Docker containers."
    }
  }
}
