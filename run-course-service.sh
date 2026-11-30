#!/usr/bin/env bash
# Run the mock Course-Service (nginxdemos/hello) for Rikkei LMS
# Usage: bash run-course-service.sh
set -euo pipefail

CONTAINER_NAME="rikkei-course-service"
IMAGE="nginxdemos/hello"
HOST_PORT=8081
CONTAINER_PORT=80

set -x

# Remove an old container with the same name (if any) so the script can be re-run
docker rm -f "$CONTAINER_NAME" 2>/dev/null || true

# Run detached, named, mapping host 8081 -> container 80 (image is pulled automatically)
docker run -d --name "$CONTAINER_NAME" -p "$HOST_PORT:$CONTAINER_PORT" "$IMAGE"

# Verify
sleep 2
docker ps --filter "name=$CONTAINER_NAME"
curl -s "http://localhost:$HOST_PORT" | grep -E "<title>|<p" || curl -s "http://localhost:$HOST_PORT"
