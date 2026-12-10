#!/bin/bash

set -e  # Exit on error

echo "🐳 Flask Todo - Docker Local Runner"
echo "====================================="

# Validate Docker is available
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed or not in PATH"
    exit 1
fi

# Clean up existing container (safer than system-wide prune)
echo ""
echo "🔄 Stopping and removing existing container..."
docker stop api 2>/dev/null || true
docker rm api 2>/dev/null || true

# Warn about system prune (not running unless explicitly requested)
if [[ -n "${FORCE_PRUNE:-}" ]]; then
    echo ""
    echo "⚠️  Removing all unused Docker resources (FORCE_PRUNE enabled)..."
    docker system prune -f
fi

# Build the image
echo ""
echo "📦 Building Docker image..."
docker build -f Dockerfile -t api .

# Run the container
echo ""
echo "🚀 Starting Flask application on port 5000..."
echo "📍 Application available at: http://localhost:5000"
docker run --rm -it \
    -v "$(pwd)"/.:/app:rw \
    -p 5000:5000 \
    --name api \
    api

echo ""
echo "✅ Container stopped. Run with 'FORCE_PRUNE=1 ./docker_run_local.sh' to clean up all unused resources." 