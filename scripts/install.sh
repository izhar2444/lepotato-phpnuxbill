#!/bin/bash
# Quick restore phpnuxbill + dashboard
set -e
echo "=== Restore phpnuxbill ==="
rsync -a files/phpnuxbill/ /var/www/html/phpnuxbill/
cp files/index.html        /var/www/html/index.html
sudo chown -R www-data:www-data /var/www/html/phpnuxbill /var/www/html/index.html
echo "=== Import DB ==="
sudo mysql -u root -e "CREATE DATABASE IF NOT EXISTS phpnuxbill;"
sudo mysql -u root phpnuxbill < files/sql/phpnuxbill.sql
echo "=== Selesai – buka http://$(hostname -I | awk '{print $1}')/phpnuxbill ==="
