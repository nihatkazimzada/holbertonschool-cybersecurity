#!/bin/bash
mkdir -p "$1"
chown root:"$2" "$1"
chmod 2750 "$1"

cat > /etc/logrotate.d/app << EOF
$1*.log {
    weekly
    missingok
    rotate 7
    compress
    notifempty
    create 0640 root $2
}
EOF
