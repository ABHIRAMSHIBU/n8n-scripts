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

BACKUP_FILE_TO_RESTORE=$1

if [ -z "${BACKUP_FILE_TO_RESTORE}" ]; then
  echo "Usage: ./restore.sh <path_to_backup_file.tar.xz>"
  echo "If no file is provided, the latest backup will be used."
  LATEST_BACKUP=$(ls -t ${BACKUP_DIR}/n8n-backup-*.tar.xz 2>/dev/null | head -1)
  if [ -z "${LATEST_BACKUP}" ]; then
    echo "No backup files found in ${BACKUP_DIR}"
    exit 1
  fi
  BACKUP_FILE_TO_RESTORE=${LATEST_BACKUP}
  echo "Restoring from latest backup: ${BACKUP_FILE_TO_RESTORE}"
fi

if [ ! -f "${BACKUP_FILE_TO_RESTORE}" ]; then
    echo "Backup file not found: ${BACKUP_FILE_TO_RESTORE}"
    exit 1
fi

if [ ! "$(sudo docker ps -q -f name=${CONTAINER_NAME})" ]; then
    echo "n8n container is not running. Starting it first to ensure consistency."
    ./start-n8n.sh
fi


echo "Stopping n8n container..."
sudo docker stop ${CONTAINER_NAME}

echo "Restoring n8n data from ${BACKUP_FILE_TO_RESTORE}..."
# I'll remove the old data before restoring
sudo rm -rf ${DATA_DIR}/*
sudo tar -xJvf "${BACKUP_FILE_TO_RESTORE}" -C "${DATA_DIR}"

echo "Starting n8n container..."
sudo docker start ${CONTAINER_NAME}

echo "Restore complete."
