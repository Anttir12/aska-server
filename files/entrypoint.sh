#!/bin/bash
set -e

PUID="${PUID:-1000}"
PGUID="${PGUID:-1000}"

export HOME=/home/aska
export USER=aska
mkdir -p /home/aska/server_files "$HOME"

chown -R "${PUID}:${PGUID}" /home/aska/server_files || true
chown -R "${PUID}:${PGUID}" "$HOME" || true

exec gosu "${PUID}:${PGUID}" "$@"
