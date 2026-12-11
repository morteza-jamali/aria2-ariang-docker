#!/bin/bash -eu

# 4. Run Glances Web UI listening on all interfaces
echo "[+] Starting Glances Web Server on 0.0.0.0:61208..."
nohup ~/.glances/bin/glances -w -B 0.0.0.0 -p 61208 > ~/glances.log 2>&1 &
