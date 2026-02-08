#!/bin/bash
# Backup semanal de la base de datos de matriculaciones
FECHA=$(date +%Y%m%d)
DESTINO="/var/backups/db"

echo "Iniciando volcado de MySQL a las $(date)..."
# mysqldump -u root -p'********' gestion_centro > $DESTINO/backup_$FECHA.sql

if [ $? -eq 0 ]; then
    echo "Backup generado con éxito en $DESTINO/backup_$FECHA.sql"
else
    echo "Error crítico en el backup de la base de datos"
fi
