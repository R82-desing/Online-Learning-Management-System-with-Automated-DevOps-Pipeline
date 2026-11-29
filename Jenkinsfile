pipeline {
    agent any
    environment {
        IMAGE_NAME = "rishabh282/lms-app"
    }
    stages {
        stage('Pull Source Code') {
            steps {
                checkout scm
            }
        }
        stage('Build Docker Image') {
            steps {
                sh 'docker build -t ${IMAGE_NAME}:latest .'
            }
        }
        stage('Push Image to Docker Hub') {
            steps {
                withCredentials([usernamePassword(credentialsId: 'dockerhub-creds', usernameVariable: 'DOCKER_USER', passwordVariable: 'DOCKER_PASS')]) {
                    sh 'echo "$DOCKER_PASS" | docker login -u "$DOCKER_USER" --password-stdin'
                    sh 'docker push ${IMAGE_NAME}:latest'
                }
            }
        }
        stage('Deploy to App Servers') {
            steps {
                sh '''
                for IP in 10.0.2.33 10.0.2.245; do
                    ssh -i /var/lib/jenkins/.ssh/lms-key -o StrictHostKeyChecking=no ubuntu@$IP "
                        docker pull ${IMAGE_NAME}:latest &&
                        docker stop lms-app || true &&
                        docker rm lms-app || true &&
                        docker run -d --name lms-app --restart always -p 80:80 ${IMAGE_NAME}:latest
                    "
                done
                '''
            }
        }
    }
}
