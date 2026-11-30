#!/bin/bash
set -euo pipefail

AWS_REGION="eu-west-1"
ECR_REPOSITORY="starttech-backend-api"
EKS_CLUSTER="starttech-cluster"
DEPLOYMENT="backend-api"
CONTAINER="backend"

echo "Getting AWS account ID..."
ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
REGISTRY="${ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com"

IMAGE_TAG=$(git -C "$(dirname "$0")/.." rev-parse --short HEAD)

echo "Running backend tests..."
cd "$(dirname "$0")/../backend"
go test ./...
go build ./...

echo "Logging in to Amazon ECR..."
aws ecr get-login-password --region "$AWS_REGION" | \
  docker login --username AWS --password-stdin "$REGISTRY"

echo "Building backend Docker image..."
docker build --platform linux/amd64 \
  -t "$REGISTRY/$ECR_REPOSITORY:$IMAGE_TAG" .

echo "Pushing image to Amazon ECR..."
docker push "$REGISTRY/$ECR_REPOSITORY:$IMAGE_TAG"

echo "Connecting to Amazon EKS..."
aws eks update-kubeconfig \
  --region "$AWS_REGION" \
  --name "$EKS_CLUSTER"

echo "Updating Kubernetes deployment..."
kubectl set image deployment/"$DEPLOYMENT" \
  "$CONTAINER"="$REGISTRY/$ECR_REPOSITORY:$IMAGE_TAG"

echo "Waiting for deployment rollout..."
kubectl rollout status deployment/"$DEPLOYMENT" --timeout=300s

echo "Backend deployment completed successfully."
