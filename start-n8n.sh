#!/bin/bash

# n8n Docker Management Scripts
# Copyright (C) 2026 Abhiram Shibu
#
# This program is free software; you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation; either version 2 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License along
# with this program; if not, write to the Free Software Foundation, Inc.,
# 51 Franklin Street, Fifth Floor, Boston, MA 02110-1301 USA.

source ./common.sh



echo "Starting n8n..."

# Check if the container already exists
if [ "$(sudo docker ps -q -f name=${CONTAINER_NAME})" ]; then
    echo "n8n container is already running."
    exit 0
fi

if [ "$(sudo docker ps -aq -f name=${CONTAINER_NAME})" ]; then
    echo "n8n container exists but is stopped, starting it."
    sudo docker start ${CONTAINER_NAME}
    exit 0
fi

echo "Creating and starting a new n8n container."
sudo docker run -d --restart unless-stopped --name ${CONTAINER_NAME} \
  --env-file .env \
  -p 5678:5678 \
  -v ${DATA_DIR}:/home/node/.n8n \
  ${IMAGE_NAME}