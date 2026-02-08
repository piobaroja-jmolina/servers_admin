#!/bin/bash

# ============================================================
# SCRIPT DE AUTOMATIZACIÓN DE REINICIO DE SERVICIOS
# Autor: Jose (Alumno en prácticas)
# Nota: Paco, he automatizado esto para que no nos llamen 
# cada lunes con que las impresoras no van.
# ============================================================

# Configuración del servidor de administración
SERVER_IP="192.168.1.190"
USUARIO="paco"

echo "Iniciando proceso de mantenimiento del servidor de impresión..."

# Paso obligatorio: SSH no acepta llaves con permisos excesivos
echo "$SSH_PRIVATE_KEY" > ./id_rsa
chmod 400 ./id_rsa
echo "Conectando al servidor central..."

# Ejecución del comando remoto para reiniciar el pool de impresión
ssh -i ./id_rsa $USUARIO@$SERVER_IP "sudo systemctl restart cups"

if [ $? -eq 0 ]; then
    echo "¡Servicio reiniciado con éxito!"
else
    echo "Error: No se pudo contactar con el servidor. Revisa el firewall."
fi

# Borramos la llave temporal después
