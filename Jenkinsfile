pipeline {
    agent any
    environment {
        APP = 'jenkins-demo'
    }
    stages {
        stage('Checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/Adama-clou/jenkins-demo.git'
            }
        }
        stage('Build') {
            steps {
                echo "Build de ${APP} (#${BUILD_NUMBER})"
                sh 'chmod +x app.sh && ./app.sh'
            }
        }
        stage('Test') {
            steps {
                sh 'chmod +x test.sh && ./test.sh'
            }
        }
    }
    post {
        success { echo '✅ Pipeline terminé avec succès' }
        failure { echo '❌ Échec du pipeline' }
        always  { echo 'Nettoyage / notification' }
    }
}