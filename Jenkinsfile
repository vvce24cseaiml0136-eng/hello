
pipeline {

    agent any

    tools {
        jdk 'JDK21'
        maven 'Maven3'
    }

    stages {

        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build') {
            steps {
                bat 'mvn clean package'
            }
        }

        stage('Test') {
            steps {
                bat 'mvn test'
            }
        }

        stage('Docker Build') {
            steps {
                bat 'docker build -t hello1:latest .'
            }
        }

        stage('Docker Login and Push') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'docker-cred',
                        usernameVariable: 'DOCKER_USER',
                        passwordVariable: 'DOCKER_TOKEN'
                    )
                ]) {
                    bat '''
                    echo %DOCKER_TOKEN% | docker login -u %DOCKER_USER% --password-stdin

                    docker tag hello1:latest %DOCKER_USER%/hello1:latest

                    docker push %DOCKER_USER%/hello1:latest

                    docker logout
                    '''
                }
            }
        }
    }

    post {
        success {
            echo 'Successfully pushed hello1 image to DockerHub!'
        }

        failure {
            echo 'Pipeline failed. Check Console Output.'
        }
    }
}
