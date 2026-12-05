
#!/bin/bash

# Author: Student
# Project: Beginner Developer Ecosystem Portfolio
# Purpose: Create a compressed backup of a folder

# Check whether the user provided a folder path
if [ $# -eq 0 ]; then
    echo "Error: Please provide a folder path."
    echo "Usage: ./backup.sh folder_path"
    exit 1
fi

source_folder="$1"

# Check whether the folder exists
if [ ! -d "$source_folder" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

# Create backup directory
backup_dir="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$backup_dir"

# Generate backup filename using current date and time
timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
backup_file="$backup_dir/backup_$timestamp.tar.gz"

# Create compressed backup
if tar -czf "$backup_file" -C "$(dirname "$source_folder")" "$(basename "$source_folder")"; then

    echo "Backup created successfully!"
    echo "Backup file: $backup_file"

    # Display backup file size
    du -h "$backup_file"

    # Save result in backup log
    echo "$(date): SUCCESS - $backup_file" >> "$backup_dir/backup.log"

else
    echo "Error: Backup creation failed."
    echo "$(date): FAILED - $source_folder" >> "$backup_dir/backup.log"
    exit 1
fi
