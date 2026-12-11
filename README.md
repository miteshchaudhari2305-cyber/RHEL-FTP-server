# RHEL FTP Server Configuration using VSFTPD

A practical Linux system administration project demonstrating the installation, configuration, and management of an FTP server on Red Hat Enterprise Linux (RHEL), with file transfer between a RHEL server and a Windows client.

## Project Overview

This project implements an FTP server using **VSFTPD (Very Secure FTP Daemon)** on RHEL.

The Windows client connects to the RHEL server over a network to upload and download files. The project covers FTP service installation, user authentication, passive mode configuration, firewall management, and troubleshooting.

## Technologies Used

| Technology | Purpose |
|---|---|
| Red Hat Enterprise Linux | FTP server operating system |
| VSFTPD | FTP server software |
| Windows | FTP client |
| VirtualBox | Virtualization platform |
| firewalld | Firewall management |
| Bash | Automation scripts |
| FTP | File transfer protocol |

## Project Architecture

```text
          WINDOWS CLIENT
                |
                |
          FTP Connection
                |
           Network
                |
                |
          RHEL SERVER
                |
           VSFTPD Service
             Port 21
                |
          Passive Ports
         40000–40100
                |
          FTP Directory
                |
          File Transfer
```

## Project Structure

```text
RHEL-FTP-Server/
│
├── README.md
│
├── configuration/
│   ├── vsftpd.conf
│   ├── firewall-status.txt
│   └── open-ports.txt
│
├── scripts/
│   ├── install-ftp.sh
│   └── configure-firewall.sh
│
├── documentation/
│   ├── architecture.md
│   └── troubleshooting.md
│
└── screenshots/
```

## Features

- VSFTPD installation and configuration.
- Local Linux user authentication.
- Anonymous FTP access disabled.
- Passive mode configuration.
- Firewall configuration using firewalld.
- FTP connectivity between RHEL and Windows.
- File upload and download operations.
- Bash scripts for installation and firewall configuration.

## Installation and Configuration

### 1. Update the RHEL system

```bash
sudo dnf update -y
```

### 2. Install VSFTPD

```bash
sudo dnf install vsftpd -y
```

### 3. Enable and start the FTP service

```bash
sudo systemctl enable --now vsftpd
```

Verify the service:

```bash
sudo systemctl status vsftpd
```

### 4. Configure VSFTPD

Open the configuration file:

```bash
sudo nano /etc/vsftpd/vsftpd.conf
```

Important settings:

```ini
anonymous_enable=NO
local_enable=YES
write_enable=YES

pasv_enable=YES
pasv_min_port=40000
pasv_max_port=40100
```

Save the configuration and restart VSFTPD:

```bash
sudo systemctl restart vsftpd
```

### 5. Configure the firewall

Allow FTP traffic:

```bash
sudo firewall-cmd --permanent --add-service=ftp
```

Allow passive mode ports:

```bash
sudo firewall-cmd --permanent --add-port=40000-40100/tcp
```

Reload the firewall:

```bash
sudo firewall-cmd --reload
```

Verify firewall rules:

```bash
sudo firewall-cmd --list-all
```

### 6. Find the RHEL server IP address

```bash
hostname -I
```

Use the actual IP address assigned to your RHEL virtual machine. It may change when the network changes.

## Connecting from Windows

1. Make sure Windows and RHEL have network connectivity.
2. Find the current RHEL IP address using `hostname -I`.
3. Open Command Prompt on Windows.
4. Enter:

```cmd
ftp <RHEL_SERVER_IP>
```

5. Enter your configured RHEL username and password when prompted.

You can also use an FTP client such as FileZilla.

**Note:** Replace `<RHEL_SERVER_IP>` with the actual IP address. Do not type the placeholder literally.

## FTP Commands

| Command | Description |
|---|---|
| `ftp <IP>` | Connect to FTP server |
| `ls` | List remote files |
| `pwd` | Display remote directory |
| `cd <directory>` | Change remote directory |
| `get <file>` | Download a file |
| `put <file>` | Upload a file |
| `mget *` | Download multiple files |
| `mput *` | Upload multiple files |
| `bye` | Disconnect from FTP |

## Service Management

Start FTP:

```bash
sudo systemctl start vsftpd
```

Stop FTP:

```bash
sudo systemctl stop vsftpd
```

Restart FTP:

```bash
sudo systemctl restart vsftpd
```

Check service status:

```bash
sudo systemctl status vsftpd
```

## Troubleshooting

| Problem | Possible Solution |
|---|---|
| FTP connection refused | Check VSFTPD service and port 21 |
| Authentication failed | Verify username and password |
| Connection timeout | Check network connectivity and firewall |
| Directory not accessible | Check FTP directory permissions and VSFTPD settings |
| Passive mode transfer failed | Verify passive port firewall rules |

For detailed troubleshooting, see `documentation/troubleshooting.md`.

## Screenshots

Screenshots of the following activities can be added to the `screenshots/` directory:

- VSFTPD installation.
- FTP configuration.
- Firewall configuration.
-
