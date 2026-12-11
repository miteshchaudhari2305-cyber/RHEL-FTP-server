#!/bin/bash

# FTP Firewall configuration 

echo "configuration FTP firewall rules..."

sudo firewall-cmd --permanent --add-service=ftp

sudo firewall-cmd --permanent --add-port=40000-40100/tcp

sudo firewall-cmd --reload 

echo "Firewall configuration completed!"
