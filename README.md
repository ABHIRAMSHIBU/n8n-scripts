# n8n Docker Management Scripts

This repository contains a set of shell scripts to easily manage an [n8n](https://n8n.io/) instance running in a Docker container. The scripts handle setup, automatic startup, updates, backups, and restores.

## Overview

These scripts simplify the administration of a self-hosted n8n instance by providing a consistent and configurable way to handle common operational tasks. By default, all n8n data and backups are stored in the `/opt/n8n/` directory on the host machine.

## Features

- **Easy Startup:** A single script to start your n8n container, which will run in the background and restart automatically on system reboots or if it crashes.
- **Configuration Driven:** All configuration is managed in a `.env` file, keeping your settings separate from the scripts.
- **One-Command Updates:** Update your n8n instance to the latest Docker image with a single command.
- **Simple Backups:** Create a compressed tarball of your entire n8n data directory with one command.
- **Easy Restore:** Restore your n8n instance from the latest backup or a specific backup file.

## Directory Structure

These scripts assume a specific directory structure on the host machine for storing persistent data. You must ensure the parent directory `/opt/n8n/` exists or has the correct permissions for Docker to create it.

- **`/opt/n8n/n8n_data/`**: This directory is mounted into the n8n container and stores all of your workflows, credentials, and other persistent data.
- **`/opt/n8n/n8n_backups/`**: This directory is where timestamped backup files (`.tar.xz`) are stored when you run the `backup.sh` script.

## Setup Instructions

Follow these steps to get your n8n instance up and running.

### Prerequisites

- **Docker:** You must have Docker installed and running on your system.
- **Permissions:** Your user must have permission to run `sudo docker` commands, or you should run the scripts as a user with Docker privileges.

### 1. Clone the Repository

Clone this repository to a location of your choice on your server.

```bash
git clone <repository_url>
cd <repository_directory>
```

### 2. Configure Your Environment

The scripts use a `.env` file to manage all configuration, including secrets.

1.  **Copy the example file:**
    ```bash
    cp .env.example .env
    ```

2.  **Edit the `.env` file:** Open the `.env` file in an editor. The most critical step is to set a secure, random string for `N8N_SECURE_COOKIE`. You can generate one with the following command:
    ```bash
    head /dev/urandom | tr -dc A-Za-z0-9 | head -c 32
    ```
    Copy the output of this command and paste it as the value for `N8N_SECURE_COOKIE`.

### 3. Make Scripts Executable

Ensure all the shell scripts are executable by running:

```bash
chmod +x *.sh
```

## Usage

All scripts are designed to be run from the root of the repository directory.

### Starting n8n

This command will start the n8n container. If the container already exists but is stopped, it will restart it.

```bash
./start-n8n.sh
```

### Backing Up n8n

This command will stop the n8n container, create a full backup of the data volume, and then restart the container.

```bash
./backup.sh
```
A new backup file will be created in `/opt/n8n/n8n_backups/` with a timestamp, e.g., `n8n-backup-20260105-143000.tar.xz`.

### Restoring from a Backup

The restore script can work in two ways:

1.  **Restore from the latest backup:**
    ```bash
    ./restore.sh
    ```

2.  **Restore from a specific backup file:**
    ```bash
    ./restore.sh /opt/n8n/n8n_backups/<your_backup_file>.tar.xz
    ```

### Updating n8n

This command will pull the latest `n8nio/n8n` Docker image, stop and remove your current container, and start a new one using the latest image, reconnecting it to your persistent data volume.

```bash
./update.sh
```
