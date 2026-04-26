#!/bin/bash

SOURCE="/home/ec2-user/learning/projects/bcp/data"
DEST="/home/ec2-user/learning/projects/bcp/backups"
LOG_FILE="/home/ec2-user/learning/projects/bcp/backup.logs"


DATE=$(date +%F-%H-%M)
FILENAME="backup-$DATE.tar.gz"

echo "Backup started at $(date)" >> $LOG_FILE

if [ ! -d "$SOURCE" ]; then
	echo "Source Directory is not found: $SOURCE" >> $LOG_FILE
	exit 1
fi


mkdir -p $DEST

if tar -czf $DEST/$FILENAME $SOURCE; then
	echo "Backup Succesful: $FILENAME" >> $LOG_FILE
else
	echo "Backup failed" >> $LOG_FILE
fi





