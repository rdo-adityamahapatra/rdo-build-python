#!/bin/bash
set -e

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

EXPORT_DIR="${1}"

# Check if export directory is provided
if [ -z "$EXPORT_DIR" ]; then
    echo -e "${RED}Error: No export directory provided.${NC}"
    echo -e "${YELLOW}Usage: $0 <export-directory>${NC}"
    echo -e "${YELLOW}Example: $0 ./python-build-output${NC}"
    exit 1
fi

echo -e "${BLUE}Building Python from source...${NC}"
docker compose build --no-cache python-builder

echo ""
echo -e "${BLUE}Starting container to build Python...${NC}"
docker compose up -d python-builder

echo ""
echo -e "${CYAN}Waiting for build to complete...${NC}"
sleep 2

echo ""
echo -e "${BLUE}Exporting build artifacts to ${YELLOW}$EXPORT_DIR${BLUE}${NC}"
mkdir -p "$EXPORT_DIR"
docker cp python-builder:/opt/python/3.9.13 "$EXPORT_DIR/"

echo ""
echo -e "${BLUE}Stopping container...${NC}"
docker compose down

echo ""
echo -e "${BLUE}Cleaning up volume data...${NC}"
docker volume rm rdo-build-python_python-build 2>/dev/null || echo -e "${CYAN}Volume already removed or doesn't exist${NC}"

echo ""
echo -e "${GREEN}Build complete! Python is available at:${NC}"
echo -e "${YELLOW}$EXPORT_DIR/3.9.13/bin/python3.9${NC}"
echo ""
echo -e "${GREEN}Done!${NC}"
