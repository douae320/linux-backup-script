#!/bin/bash
SOURCE="/home/douae/projet_data"
DEST="/home/douae/sauvegardes"
LOG="/home/douae/backup.log"
DATE=$(date +%Y-%m-%d_%H-%M)
ARCHIVE="$DEST/sauvegarde_$DATE.tar.gz"
if [ ! -d "$SOURCE" ]; then
    echo "$(date) : ERREUR - le dossier $SOURCE n'existe pas" >> "$LOG"
    exit 1
fi
mkdir -p "$DEST"
tar -czf "$ARCHIVE" -C /home/douae projet_data
if [ $? -eq 0 ]; then
    echo "$(date) : OK - sauvegarde créée : $ARCHIVE" >> "$LOG"
else
    echo "$(date) : ERREUR - la sauvegarde a échoué" >> "$LOG"
fi
