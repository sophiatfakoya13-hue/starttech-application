#!/bin/bash
set -euo pipefail

HEALTH_URL="https://d2gjlt7iu625t6.cloudfront.net/api/v1/health"

echo "Checking backend health..."

HTTP_STATUS=$(curl -sS -o /tmp/starttech-health.json \
  -w "%{http_code}" "$HEALTH_URL")

cat /tmp/starttech-health.json
echo

if [ "$HTTP_STATUS" -ne 200 ]; then
  echo "Health check failed. HTTP status: $HTTP_STATUS"
  exit 1
fi

echo "Backend health check passed."