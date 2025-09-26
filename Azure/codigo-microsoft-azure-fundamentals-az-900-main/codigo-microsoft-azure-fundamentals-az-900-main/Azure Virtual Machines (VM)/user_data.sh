#!/bin/bash
sudo su
apt-get -y update
apt-get -y install nginx
echo "<h1>Hola Mundo desde $(hostname)</h1>" > /var/www/html/index.html





sudo mkdir /var/www/html/imagen

sudo sh -c 'echo "esto son mis imagenes" > index.html'

Para acceder a la VM por ssh:
--> ssh -i C:\Users\gomez\Downloads\VM-video_key.pem azureuser@130.107.144.94
        siendo C:\Users\gomez\Downloads\VM-video_key.pem el archivo que descargas al crear la VM