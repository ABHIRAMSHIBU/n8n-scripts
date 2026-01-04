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

echo "Pulling latest n8n image..."
sudo docker pull ${IMAGE_NAME}

if [ "$(sudo docker ps -q -f name=${CONTAINER_NAME})" ]; then
    echo "Stopping n8n container..."
    sudo docker stop ${CONTAINER_NAME}
fi

if [ "$(sudo docker ps -aq -f name=${CONTAINER_NAME})" ]; then
    echo "Removing n8n container..."
    sudo docker rm ${CONTAINER_NAME}
fi

echo "Starting n8n with the new image..."
./start-n8n.sh
