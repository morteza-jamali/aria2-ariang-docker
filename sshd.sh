#!/bin/bash -eu

# TODO: Fix this line for more security

apt install openssh-server -y \
    && rm -rf /var/lib/apt/lists/*

# Configure OpenSSH: allow root login with password
sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config \
    && sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

# Fix PAM session issue for non-interactive shells
sed -i 's@session\s*required\s*pam_loginuid.so@session optional pam_loginuid.so@g' /etc/pam.d/sshd

service ssh start