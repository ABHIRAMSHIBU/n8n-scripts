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

if [ "$1" == "--restore" ]; then
  echo "Restore flag detected. Please use restore.sh for restoring from a backup."
  exit 1
fi

if [ ! "$(sudo docker ps -q -f name=${CONTAINER_NAME})" ]; then
    echo "n8n container is not running. Starting it first."
    ./start-n8n.sh
fi

echo "Stopping n8n container..."
sudo docker stop ${CONTAINER_NAME}

echo "Backing up n8n data..."
sudo mkdir -p ${BACKUP_DIR}
BACKUP_FILE="${BACKUP_DIR}/n8n-backup-$(date +%Y%m%d-%H%M%S).tar.xz"
sudo tar -cJvf "${BACKUP_FILE}" -C "${DATA_DIR}" .

echo "Starting n8n container..."
sudo docker start ${CONTAINER_NAME}

echo "Backup complete: ${BACKUP_FILE}"
