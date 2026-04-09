#!/bin/bash

echo "Updating system..."
yum update -y || apt update -y

echo "Installing packages..."
yum install httpd mariadb-server git -y || apt install apache2 mariadb-server git -y

echo "Starting services..."
systemctl start httpd || systemctl start apache2
systemctl start mariadb

echo "Setup complete!"