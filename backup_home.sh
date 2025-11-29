SOURCE_DIR="$PWD"
BACKUP_DIR="$PWD/backups"
DATE=$(date +%Y%m%d_%H%M%S)

mkdir -p "$BACKUP_DIR"
tar -czf "$BACKUP_DIR/home_backup_$DATE.tar.gz" "$SOURCE_DIR"

find "$BACKUP_DIR" -type f -name "*.tar.gz" -mtime +7 -exec rm {} \;

echo "Backup completed successfully!"