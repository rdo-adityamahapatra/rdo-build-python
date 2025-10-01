#!/bin/bash
set -e

echo "Building Python from source..."
docker compose build --no-cache python-builder

echo ""
echo "Exporting build artifacts to bind mount location..."
docker compose run --rm export-build

echo ""
echo "Build complete! Python is available at:"
echo "/home/aditya.mahapatra/Dev/Docker/volumes/rocky9-python-build/opt/python/3.9.13/bin/python3.9"
echo ""
echo "Done!"
