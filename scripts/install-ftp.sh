#!/bin/bash

# FTP  server installation script 

echo "installing VSFTPD..."

sudo dnf install vsftpd -y

echo "enabling FTP service..." 

sudo systemctl enable --now vsftpd  

echo "checking FTP service..."

sudo systemctl status vsftpd --no-pager

echo "FTP installation completed!"

sudo firewall-cmd --list-all


