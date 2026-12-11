# RHEL FTP Server – Troubleshooting Guide

## 1. Introduction

This document explains common problems encountered while configuring and using the VSFTPD FTP server on Red Hat Enterprise Linux (RHEL), along with their solutions.

## 2. Common Problems and Solutions

### Problem 1: FTP Service Not Running

**Symptoms:**
- Windows cannot connect to the FTP server.
- Connection refused error.

**Check service status:**

```bash
sudo systemctl status vsftpd
```

**Solution:**

```bash
sudo systemctl start vsftpd
sudo systemctl enable vsftpd
```

### Problem 2: FTP Port 21 Not Accessible

**Symptoms:**
- Connection timed out.
- Unable to establish FTP connection.

**Check whether port 21 is listening:**

```bash
sudo ss -tlnp | grep :21
```

**Allow FTP through the firewall:**

```bash
sudo firewall-cmd --permanent --add-service=ftp
sudo firewall-cmd --