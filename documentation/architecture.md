# RHEL FTP Server – Project Architecture

## 1. Project Overview

This project demonstrates how to configure an FTP (File Transfer Protocol) server on Red Hat Enterprise Linux (RHEL) using the VSFTPD service.

The FTP server allows a Windows client to connect to the RHEL server and transfer files over a network.

## 2. Project Architecture

```text
          RHEL FTP SERVER
        (Red Hat Enterprise Linux)
                  |
                  |
             VSFTPD Service
              (Port 21)
                  |
          Passive Mode Ports
          (40000–40100/TCP)
                  |
             Network
                  |
                  |
          WINDOWS CLIENT
                  |
             FTP Client
                  |
          File Download/Upload
```

## 3. Technologies Used

- **Operating System:** Red Hat Enterprise Linux (RHEL)
- **FTP Server:** VSFTPD
- **Client Operating System:** Windows
- **Protocol:** FTP
- **Control Port:** TCP 21
- **Passive Data Ports:** TCP 40000–40100
- **Firewall:** firewalld
- **Virtualization:** Oracle VirtualBox

## 4. Working Process

1. Install the VSFTPD package on RHEL.
2. Configure the FTP server using `/etc/vsftpd/vsftpd.conf`.
3. Enable local user authentication.
4. Configure passive mode ports.
5. Allow FTP and passive ports through the RHEL firewall.
6. Start and enable the VSFTPD service.
7. Find the RHEL server's IP address.
8. Connect to the FTP server from Windows using the FTP client.
9. Authenticate using the configured RHEL username and password.
10. Transfer files between Windows and RHEL.

## 5. Network Configuration

The Windows client and RHEL virtual machine must have network connectivity.

Find the RHEL IP address using:

```bash
hostname -I
```

Check FTP service status:

```bash
sudo systemctl status vsftpd
```

Check whether FTP is listening:

```bash
sudo ss -tlnp | grep :21
```

## 6. Security Configuration

- Anonymous FTP access is disabled.
- Local user authentication is enabled.
- Firewall rules restrict access to configured FTP ports.
- Passive mode is configured for data transfer.

**Note:** Standard FTP does not encrypt usernames, passwords, or transferred files. Use SFTP or FTPS when encrypted file transfer is required.

## 7. Project Outcome

Successfully configured an FTP server on RHEL and established communication with a Windows client, demonstrating network connectivity, user authentication, firewall configuration, and file transfer.