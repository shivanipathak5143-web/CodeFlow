#!/bin/bash
# Deploy script for RepoLens
# Usage: /opt/repolens/deploy.sh <image_uri>

IMAGE_URI="$1"

# Pull the new image
docker pull "$IMAGE_URI"

# Stop and remove old container if it exists
docker stop repolens-app 2>/dev/null || true
docker rm repolens-app 2>/dev/null || true

# Run the new container
docker run -d \
  --name repolens-app \
  -p 8000:8000 \
  -v /opt/repolens/data:/data \
  "$IMAGE_URI"

echo "Deployment complete using image: $IMAGE_URI"