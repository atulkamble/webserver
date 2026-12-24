#!/bin/bash
set -e

# Install Apache and Git
yum update -y
yum install -y httpd git

# Deploy Pong Game
git clone https://github.com/atulkamble/pong-game.git /tmp/pong-game
cp -r /tmp/pong-game/* /var/www/html/
rm -rf /tmp/pong-game

# Configure permissions
chown -R apache:apache /var/www/html
chmod -R 755 /var/www/html

# Start and enable Apache
systemctl enable --now httpd
