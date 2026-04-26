# Backup Automation Script

## Overview

This project is a Bash-based automation script that creates cpmpressed backups of a specified directory. It uses timestamp-based naming, validates input paths, and log all activities for tracking and debugging.


## Features

- Automated directory backup using `tar`
- Timestamp based backup filenames
- Destination directory auto-creation
- Source directory validation
- Logging of backup status (Success/failure)
- Cron-ready automation


## Technologies Used

- Linux
- Bash Scripting
- tar (compression utility)
- Cron (optional)

## How it works

1. Defines source and destination directories
2. Generates timestamp for unique backup name
3. Validates if source directory exists
4. Creates destination directory if not present
5. Compresses source directory into `.tar.gz`
6. Logs success or failure in log file


## Setup Instructions

### 1. Make script executable

```bash
chmod +x backup.sh
```
 
