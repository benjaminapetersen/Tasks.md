#!/bin/bash

# VERSION_TAG=3.0.9
PUID=1000
PGID=1000
EXTERNAL_PORT=8999
CONTAINER_NAME="dev.md"
# TITLE="${CONTAINER_NAME}"

# Overrides
DEV_TAG="0.0.1"
DEV_NAME="${CONTAINER_NAME}"
DEV_REGISTRY="benjaminapetersen"
DEV_IMAGE="${DEV_REGISTRY}/${DEV_NAME}:${DEV_TAG}"

echo "STOPPING ${DEV_NAME}..."
docker stop "$DEV_NAME"

echo "DELETING ${DEV_NAME}..."
docker rm "$DEV_NAME"
sleep .5

echo "BUILDING ${DEV_IMAGE}..."
docker build -t "${DEV_IMAGE}" .
sleep .5

echo "STARTING ${DEV_IMAGE}..."
# Run tasks.md, an interesting Markdown based task manager.
# Would be great if it supported:
# - Projects
# - Checkboxes in the Markdown files
# unfortunately I don't think its usable as-is.
docker run -d \
  --name "${DEV_NAME}" \
  -e PUID=${PUID} \
  -e PGID=${PGID} \
  -e TITLE="${TITLE}" \
  -e BASE_PATH="/tasks.md/" \
  -e LOCAL_IMAGES_CLEANUP_INTERVAL=1440 \
  -p ${EXTERNAL_PORT}:8080 \
  -v $PWD/dev_tasks_files/:/tasks/ \
  -v $PWD/dev_config_files/:/config/ \
  --restart unless-stopped \
  "${DEV_IMAGE}"
  # baldissaramatheus/tasks.md:${VERSION_TAG}

echo "Running Task.md in the background...."
echo "If killed, can restart without running this script again:"
echo "  docker start <pid>"
echo "Visit:"
echo "  http://localhost:${EXTERNAL_PORT}/tasks.md/"
echo ""
echo "If not available, be sure the container is running."
echo "Running $DEV_TAG (consider updating one in a while!)"
echo "View releases: https://github.com/BaldissaraMatheus/Tasks.md/releases"
echo ""
echo "THIS IS MY OWN DEV VERSION!!!!"
echo "benjaminapetersen/tasks-dev.md:latest"
echo "END OF SCRIPT..."

echo "LOGS FOR ${DEV_NAME}..."
docker logs -f "${DEV_NAME}"
echo "DEV BUILD!!!!"
echo "DEV BUILD!!!!"
echo "DEV BUILD!!!!"