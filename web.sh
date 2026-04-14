#!/bin/bash
apt update -y
apt install wget unzip apache2 -y
systemctl start apache2
systemctl enable apache2
wget https://www.tooplate.com/zip-templates/2151_winter_gallery.zip
unzip -o 2151_winter_gallery.zip 
cp -r 2151_winter_gallery/* /var/www/html/
systemctl restart apache2