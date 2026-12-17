#!/bin/sh
set -eu

if [ -z "${XRAY_CONFIG_B64:-}" ]; then
  echo "XRAY_CONFIG_B64 is not set" >&2
  exit 1
fi

mkdir -p /etc/xray
printf '%s' "$XRAY_CONFIG_B64" | base64 -d > /etc/xray/config.json
exec /usr/bin/xray run -c /etc/xray/config.json
