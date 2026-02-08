#!/bin/bash
# Monitor de espacio en disco para el servidor de administración
UMBRAL=85
ESPACIO=$(df -h / | grep / | awk '{ print $5 }' | sed 's/%//g')

if [ "$ESPACIO" -gt "$UMBRAL" ]; then
    echo "ALERTA: El espacio en disco ha superado el $UMBRAL%. Espacio actual: $ESPACIO%"
    # Aquí iría el envío de mail al administrador
else
    echo "Espacio en disco OK: $ESPACIO%"
fi
