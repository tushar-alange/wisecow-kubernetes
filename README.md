# Wisecow Application – Docker & Kubernetes Deployment

## 1. Project Overview

Wisecow is a simple application containerized using Docker and deployed on Kubernetes. The project demonstrates containerization, orchestration, HTTPS configuration, and automated CI/CD.

## 2. Technologies Used

- Docker – Application containerization
- Kubernetes – Container orchestration
- Docker Hub – Docker image storage
- NGINX Ingress Controller – External application access
- OpenSSL – TLS certificate generation
- GitHub Actions – CI/CD automation

## 3. Architecture

1. Source code is stored in GitHub.
2. GitHub Actions builds the Docker image.
3. The image is pushed to Docker Hub.
4. Kubernetes pulls the image and runs application containers in Pods.
5. NGINX Ingress handles external access using HTTPS.

## 4. Deployment

### Build Docker Image

```bash
docker build -t wisecow .
```

### Run Locally

```bash
docker run -d -p 4499:4499 wisecow
```

### Deploy on Kubernetes

```bash
kubectl apply -f k8s/
```

### Verify Deployment

```bash
kubectl get pods
kubectl get services
kubectl get ingress
```

## 5. CI/CD Pipeline

GitHub Actions automates the following process:

- Builds the Docker image on code push.
- Pushes the image to Docker Hub.
- Updates the Kubernetes Deployment with the latest image.
- Verifies successful rollout.

## 6. Screenshots

### Docker Image (Docker Desktop)
![Docker Image](screenshots/docker-desktop.png)

### Docker Hub Repository
![Docker Hub](screenshots/docker-hub.png)

### Kubernetes Pods
![Kubernetes Pods](screenshots/kubernetes-pods.png)

### Ingress Configuration
![Ingress](screenshots/ingress.png)

### GitHub Actions CI/CD
![GitHub Actions](screenshots/github-actions.png)

### Application Running over HTTPS
![Wisecow HTTPS](screenshots/wisecow-https.png)


## 7. Repository

GitHub: https://github.com/tushar-alange/wisecow-kubernetes