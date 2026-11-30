#!/bin/bash
set -euo pipefail

BUCKET="starttech-frontend-bucket-sophiatfakoya13-2026"
DISTRIBUTION_ID="E34606ZULPLTGN"

echo "Building frontend..."
cd "$(dirname "$0")/../frontend"
npm ci
npm run build

echo "Deploying frontend to S3..."
aws s3 sync dist/ "s3://${BUCKET}/" --delete

echo "Invalidating CloudFront cache..."
aws cloudfront create-invalidation \
  --distribution-id "$DISTRIBUTION_ID" \
  --paths "/*"

echo "Frontend deployment completed successfully." 