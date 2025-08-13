pipeline {
    agent any

    stages {
        stage('Clone Repository') {
            steps {
                git branch: 'main', url: 'https://github.com/YOUR-USERNAME/jenkins-file-upload-ci.git'
            }
        }

        stage('Prepare Upload') {
            steps {
                sh 'chmod +x upload.sh'
            }
        }

        stage('Upload Files') {
            steps {
                withCredentials([sshUserPrivateKey(credentialsId: 'my-server-key', keyFileVariable: 'SSH_KEY')]) {
                    sh './upload.sh'
                }
            }
        }
    }
}
