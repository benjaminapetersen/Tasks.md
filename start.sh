#!/bin/bash

# VERSION_TAG=2.5.4
VERSION_TAG=0.0.1
PUID=1000
PGID=1000
EXTERNAL_PORT=8999
CONTAINER_NAME="tasks.md.dev.${VERSION_TAG}"
TITLE="${CONTAINER_NAME}"



# Run tasks.md, an interesting Markdown based task manager.
# Would be great if it supported:
# - Projects
# - Checkboxes in the Markdown files
# unfortunately I don't think its usable as-is.
# docker run -d \
#   --name ${CONTAINER_NAME} \
#   -e PUID=${PUID} \
#   -e PGID=${PGID} \
#   -e TITLE="${TITLE}" \
#   -e BASE_PATH="/tasks.md" \
#   -e LOCAL_IMAGES_CLEANUP_INTERVAL=1440 \
#   -p ${EXTERNAL_PORT}:8080 \
#   -v $PWD/tasks/:/tasks/ \
#   -v $PWD/config/:/config/ \
#   --restart unless-stopped \
#   baldissaramatheus/tasks.md:${VERSION_TAG}
docker run -d \
  --name ${CONTAINER_NAME} \
  -e PUID=${PUID} \
  -e PGID=${PGID} \
  -e TITLE="${TITLE}" \
  -e LOCAL_IMAGES_CLEANUP_INTERVAL=1440 \
  -p ${EXTERNAL_PORT}:8080 \
  -v $PWD/tasks/:/tasks/ \
  -v $PWD/config/:/config/ \
  --restart unless-stopped \
  baldissaramatheus/tasks.md:${VERSION_TAG}


echo "Running Task.md in the background...."
echo "If killed, can restart without running this script again:"
echo "  docker start <pid>"
echo "Visit:"
echo "  http://localhost:${EXTERNAL_PORT}/tasks.md/"
echo ""
echo "If not available, be sure the container is running."
echo "Running $VERSION_TAG (consider updating one in a while!)"
echo "View releases: https://github.com/BaldissaraMatheus/Tasks.md/releases"
echo "DEV BUILD!!!!"
echo "DEV BUILD!!!!"
echo "DEV BUILD!!!!"