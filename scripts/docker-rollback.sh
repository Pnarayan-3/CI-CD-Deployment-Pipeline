#!/usr/bin/env bash

set -euo pipefail

CONTAINER_NAME="${CONTAINER_NAME:-terraform-demo}"
PREVIOUS_IMAGE="${PREVIOUS_IMAGE:-}"

if [ -z "$PREVIOUS_IMAGE" ]; then
    echo "ERROR: PREVIOUS_IMAGE is not set."
    exit 1
fi

echo "Starting Docker rollback..."

# Remove the failed container if it exists.
docker rm -f "$CONTAINER_NAME" 2>/dev/null || true

# Pull the previous known-good image.
docker pull "$PREVIOUS_IMAGE"

# Start the previous version.
docker run -d \
    --name "$CONTAINER_NAME" \
    -p 8080:80 \
    "$PREVIOUS_IMAGE"

echo "Waiting for previous version..."

for ((attempt = 1; attempt <= 10; attempt++)); do
    echo "Health check attempt: $attempt"

    if curl -fsS http://localhost:8080 -o /dev/null; then
        echo "Rollback successful!"
        exit 0
    fi

    sleep 2
done

echo "ERROR: Rollback health check failed."
exit 1
