
# CI/CD Deployment Pipeline

An end-to-end CI/CD automation project demonstrating infrastructure validation, containerization, automated testing, security scanning, image publishing, and deployment workflows using GitHub Actions, Terraform, Docker, and Docker Compose.

## Project Overview

This project demonstrates how modern DevOps practices can automate application validation and deployment through a structured CI/CD pipeline.

It integrates infrastructure-as-code validation, shell scripting, Docker image management, container health monitoring, and mock deployment workflows.

The project uses a static web application called DeployFlow as its demonstration application.

## Architecture

```mermaid
flowchart TD
    A[Developer Push / Pull Request] --> B[GitHub Actions]
    B --> C[Terraform Validation]
    B --> D[Security Scanning]
    B --> E[Shell Script Validation]
    C --> F[Quality Gate]
    D --> F
    E --> F
    F --> G[Docker Build]
    G --> H[Docker Image Testing]
    H --> I[Trivy Security Scan]
    I --> J[Publish Image to GHCR]
    J --> K[Docker Deployment]
    K --> L[Health Checks]
    L --> M[Deployment Verification]
    M --> N[Rollback on Failure]
```

## Technology Stack

| Category | Technologies |
|---|---|
| CI/CD | GitHub Actions |
| Infrastructure as Code | Terraform |
| Containerization | Docker |
| Container Orchestration | Docker Compose |
| Container Registry | GitHub Container Registry |
| Security Scanning | Trivy, Checkov |
| Shell Validation | ShellCheck |
| Scripting | Bash |
| Application | HTML, CSS |
| Version Control | Git, GitHub |

## Project Structure

```text
CI-CD-Deployment-Pipeline/
│
├── .github/
│   └── workflows/
│
├── app/
│   └── index.html
│
├── scripts/
│
├── tests/
│
├── terraform/
│
├── Dockerfile
├── compose.yaml
├── .dockerignore
└── README.md
```

## Key Features

### 1. Automated CI/CD
- Automated GitHub Actions workflows.
- Pull request quality gates.
- Infrastructure and application validation.
- Workflow concurrency controls.

### 2. Terraform Validation
- Terraform formatting and validation.
- Infrastructure security checks.
- Environment-specific configuration.
- Remote state concepts and documentation.

### 3. Docker Containerization
- Multi-stage Docker builds.
- Optimized Docker build context.
- Docker image tagging.
- Container health checks.
- CPU and memory resource limits.

### 4. Security and Quality
- Trivy container image scanning.
- Checkov infrastructure scanning.
- ShellCheck script validation.
- GitHub Actions security practices.

### 5. Image Publishing
- Automated image publishing to GHCR.
- Version and commit-based image tagging.
- Container image pull verification.

### 6. Deployment and Rollback
- Environment-based deployment workflows.
- Mock deployment automation.
- Docker deployment simulation.
- Previous-image rollback strategy.
- Deployment health verification.

## Running Locally

### Prerequisites

- Git
- Docker Desktop
- Docker Compose

### Clone the repository

```bash
git clone https://github.com/Pnarayan-3/CI-CD-Deployment-Pipeline.git

cd CI-CD-Deployment-Pipeline
```

### Build and start the application

```bash
docker compose up -d --build
```

### Verify the container

```bash
docker compose ps
```

### Access the application

Open:

http://localhost:8080

### View logs

```bash
docker compose logs
```

### Stop the application

```bash
docker compose down
```

## CI/CD Workflow

The project uses separate GitHub Actions workflows for:

1. Terraform validation and security.
2. Shell script validation.
3. Deployment testing.
4. Docker image building and testing.
5. Container security scanning.
6. GHCR publishing and pull verification.
7. Docker Compose validation.
8. Deployment and rollback simulation.

## Deployment Approach

The project currently demonstrates deployment using GitHub Actions and Docker in a controlled CI environment.

Terraform infrastructure deployment is simulated, allowing infrastructure validation and pipeline development without requiring an active AWS account.

## Future Improvements

- Deploy infrastructure to AWS.
- Integrate Amazon ECR.
- Introduce Kubernetes deployment using Amazon EKS.
- Add Prometheus and Grafana monitoring.
- Implement advanced deployment strategies such as blue-green and canary deployments.

## Author

**Pushkar Narayan**

Software Developer | Cloud & DevOps | CI/CD Automation

GitHub: https://github.com/Pnarayan-3

---

If you find this project useful, consider giving it a star!
