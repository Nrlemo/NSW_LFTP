#!/bin/bash

IP_PREFIX="192.168.10."

read -p "Ingrese ultimos digitos de la ip de la NSW $IP_PREFIX []:" IP_SUFIX
IP_NSW=${IP_PREFIX}${IP_SUFIX}
echo "ingresate la ip: $IP_NSW"

read -p "Ingrese puerto FTP de la NSW:" NSW_PORT
read -p "Ingrese usuario:" NSW_USER
read -p "Ingrese password:" NSW_PASS


echo "Ingresando a la NSW via FTP"

lftp -u $NSW_USER,$NSW_PASS ftp://$IP_NSW:$NSW_PORT
