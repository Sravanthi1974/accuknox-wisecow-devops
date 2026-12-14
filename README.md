# Wisecow – Docker, Kubernetes, CI/CD & HTTPS Deployment

## Project Overview

This project demonstrates containerization and Kubernetes deployment of the Wisecow application with automated Docker image building and publishing using GitHub Actions.

NGINX is configured as a reverse proxy to enable HTTPS communication using a Kubernetes TLS Secret.

## Architecture

GitHub Repository → GitHub Actions → Docker Image → GitHub Container Registry (GHCR) → Kubernetes Deployment → Wisecow Application

For secure communication:

Client → HTTPS (443) → NGINX Reverse Proxy → Wisecow Service (4499)

## Technologies Used

- Docker
- Kubernetes
- GitHub Actions
- GitHub Container Registry (GHCR)
- NGINX
- TLS/SSL
- YAML
- Bash
- Linux

## Project Structure

```text
accuknox-wisecow-devops/
│
├── .github/
│   └── workflows/
│       └── docker-build.yml
│
├── k8s/
│   ├── deployment.yaml
│   ├── service.yaml
│   ├── nginx-deployment.yaml
│   ├── nginx-service.yaml
│   └── nginx.conf
│
├── Dockerfile
├── wisecow.sh
├── README.md
└── .gitignore
```

## 1. Dockerization

Created a Dockerfile using Ubuntu 22.04 and installed the required dependencies:

- Bash
- Fortune-mod
- Cowsay
- Netcat

### Build the Docker image

```bash
docker build -t wisecow:v1 .
```

### Run the container

```bash
docker run -d --name wisecow-container -p 4499:4499 wisecow:v1
```

### Test the application

```bash
curl http://localhost:4499
```

The application returns a fortune message with ASCII cow output.

## 2. Kubernetes Deployment

Created Kubernetes Deployment and Service manifests.

The application Deployment runs two replicas.

### Deploy the application

```bash
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
```

### Verify the deployment

```bash
kubectl get deployments
kubectl get pods
kubectl get services
```

## 3. CI/CD Using GitHub Actions

Implemented a GitHub Actions workflow to automate Docker image building and publishing to GitHub Container Registry (GHCR).

Workflow file:

`.github/workflows/docker-build.yml`

### Workflow execution steps

1. Checks out the source code from the GitHub repository.
2. Authenticates with GitHub Container Registry using `GITHUB_TOKEN`.
3. Sets up Docker Buildx.
4. Builds the Wisecow Docker image.
5. Pushes the image to GHCR.

### Workflow triggers

- Automatically runs when code is pushed to the `main` branch.
- Can also be triggered manually through the GitHub Actions interface.

### Published Docker image

```text
ghcr.io/sravanthi1974/accuknox-wisecow-devops:latest
```

### Pull the published image

```bash
docker pull ghcr.io/sravanthi1974/accuknox-wisecow-devops:latest
```

### Continuous Deployment Status

The Docker image build and publishing process is automated through GitHub Actions. Kubernetes deployment to the local Docker Desktop cluster is currently performed manually using the Kubernetes manifests.

Automatic Kubernetes deployment is an additional challenge goal and has not been implemented in this version.

## 4. HTTPS/TLS Configuration

Configured NGINX as a reverse proxy to provide HTTPS access to the Wisecow application.

### TLS configuration

- Created a self-signed TLS certificate.
- Created a Kubernetes TLS Secret named `wisecow-tls`.
- Created a ConfigMap named `wisecow-nginx-config`.
- Mounted the TLS certificate and NGINX configuration into the NGINX container.
- Configured NGINX to listen on port 443 and forward requests to the Wisecow Service on port 4499.

### Create the Kubernetes TLS Secret

Generate or obtain a certificate and private key, then run:

```bash
kubectl create secret tls wisecow-tls \
  --cert=tls.crt \
  --key=tls.key
```

### Create the NGINX ConfigMap

```bash
kubectl create configmap wisecow-nginx-config \
  --from-file=nginx.conf=k8s/nginx.conf
```

### Apply the NGINX configuration

```bash
kubectl apply -f k8s/nginx-deployment.yaml
kubectl apply -f k8s/nginx-service.yaml
```

### Verify HTTPS Service

```bash
kubectl get pods
kubectl get services
kubectl get secrets
```

### Test HTTPS locally

```bash
kubectl port-forward service/wisecow-https 8443:443
```

In another terminal:

```bash
curl -k -i https://127.0.0.1:8443/
```

Expected result: HTTP 200 response with the Wisecow fortune and ASCII cow output.

Note: The project uses a self-signed certificate for local testing. The `-k` option skips certificate verification. A trusted certificate should be used in production.

## 5. Security Considerations

- TLS private keys and PFX certificate files are excluded using `.gitignore`.
- Kubernetes TLS credentials are stored in a Kubernetes Secret.
- GitHub Actions uses the automatically provided `GITHUB_TOKEN` to publish the image.
- The self-signed certificate is intended for testing, not production use.

## 6. Verification

The following components were tested:

- Docker image built successfully.
- Wisecow container returned HTTP 200.
- Kubernetes application Deployment reached the desired replica count.
- Kubernetes Service successfully exposed the application.
- GitHub Actions successfully built and published the Docker image.
- NGINX pod started successfully.
- HTTPS request returned HTTP 200 through the NGINX reverse proxy.

## 7. Original Application

Source repository: https://github.com/nyrahul/wisecow

This repository contains the Docker, Kubernetes, CI/CD, and HTTPS configuration developed for the assessment.
