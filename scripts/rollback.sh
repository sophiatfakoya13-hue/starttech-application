#!/bin/bash
set -euo pipefail

DEPLOYMENT="backend-api"

echo "Checking deployment history..."

kubectl rollout history deployment/"$DEPLOYMENT"

echo "Rolling back to the previous revision..."

kubectl rollout undo deployment/"$DEPLOYMENT"

echo "Waiting for rollback to complete..."

kubectl rollout status deployment/"$DEPLOYMENT" --timeout=300s

echo "Rollback completed successfully."