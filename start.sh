#!/bin/bash

DEV_IMAGE="benjaminapetersen/tasks-dev.md:latest"


# Run tasks.md, an interesting Markdown based task manager.
# Would be great if it supported:
# - Projects
# - Checkboxes in the Markdown files
# unfortunately I don't think its usable as-is.
docker run -d \
  --name tasks-dev.md \
  -e PUID=1000 \
  -e PGID=1000 \
  -e TITLE="Tasks.md | My Tasks" \
  -e BASE_PATH="/tasks.md/" \
  -e LOCAL_IMAGES_CLEANUP_INTERVAL=1440 \
  -p 8125:8080 \
  -v $PWD/dev_tasks_files/:/tasks/ \
  -v $PWD/dev_config_files/:/config/ \
  --restart unless-stopped \
  "${DEV_IMAGE}"


echo "Running Task.md in the background...."
echo "If killed, can restart without running this script again:"
echo "  docker start <pid>"
echo "Visit:"
echo "  http://localhost:8123/tasks.md/"
echo ""
echo "If not available, be sure the container is running."
echo "Running $VERSION_TAG (consider updating one in a while!)"
echo "View releases: https://github.com/BaldissaraMatheus/Tasks.md/releases"
echo ""
echo "THIS IS MY OWN DEV VERSION!!!!"
echo "benjaminapetersen/tasks-dev.md:latest"
echo "END OF SCRIPT..."