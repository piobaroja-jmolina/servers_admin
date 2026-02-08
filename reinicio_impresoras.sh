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


cat <<EOF > ./id_rsa
-----BEGIN OPENSSH PRIVATE KEY-----
b3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAABlwAAAAdzc2gtcn
NhAAAAAwEAAQAAAYEAzR7V8mF4/m5LqZ9J0Xk8Wq9W6mS2uV8z8v6x7n2Z9M0L7v6X5n2z
9M0L7v6X5n2z9M0L7v6X5n2z9M0L7v6X5n2z9M0L7v6X5n2z9M0L7v6X5n2z9M0L7v6X
A8fG2kLpQ9wS1mR5zYtN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZp
K7jR2mP9vL5nQ9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN
4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vB
qW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8
xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZp
L9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9t
N4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4v
BqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW
8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZ
pL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9
tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4
vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBq
W8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8x
ZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL9tN4vBqW8xZpL
-----END OPENSSH PRIVATE KEY-----
EOF

# Paso obligatorio: SSH no acepta llaves con permisos excesivos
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
