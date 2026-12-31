#!/bin/bash

set -e

mkdir -p "$1"

chown root:"$2" "$1"
chmod 2750 "$1"

cat > /etc/logrotate.d/app <<EOF
$1/*.log {
    daily
    rotate 7
    missingok
    notifempty
    create 0640 root $2
}
EOF

chown root:root /etc/logrotate.d/app
chmod 644 /etc/logrotate.d/app
