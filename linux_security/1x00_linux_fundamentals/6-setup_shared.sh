#!/bin/bash
set -e
mkdir -p "$1"
chown "root:$2" "$1"
chmod 3770 "$1"
