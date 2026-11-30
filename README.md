# StartTech Application

## Overview

StartTech is a full-stack application deployed on Amazon Web Services (AWS) using a containerized backend and a frontend delivery pipeline.

## Project Structure

```text
starttech-application/
├── .github/
│   └── workflows/
│       ├── frontend-ci-cd.yml
│       └── backend-ci-cd.yml
├── frontend/
├── backend/
├── k8s/
│   ├── deployment.yaml
│   ├── service.yaml
│   ├── ingress.yaml
│   └── mongodb.yaml
├── scripts/
├── iam-policy.json
└── README.md
```

## Technology Stack

- Frontend: React, TypeScript and Vite
- Backend: Go
- Containerization: Docker
- Container orchestration: Amazon EKS and Kubernetes
- Container registry: Amazon ECR
- Frontend hosting: Amazon S3 and CloudFront
- Database: MongoDB
- Caching: Amazon ElastiCache for Redis
- CI/CD: GitHub Actions
- Infrastructure: Terraform

## Deployment

The application uses separate GitHub Actions workflows for frontend and backend deployments.

### Frontend

The frontend workflow installs dependencies, runs security audits, builds the application, deploys the build to Amazon S3 and invalidates the CloudFront cache.

### Backend

The backend workflow runs Go tests, builds the application, creates and scans a Docker image, pushes the image to Amazon ECR and deploys it to Amazon EKS.

## Kubernetes

Kubernetes manifests are maintained in the `k8s/` directory.

## AWS Region

`eu-west-1` (Ireland)