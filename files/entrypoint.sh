#!/bin/bash
set -e

# Fix ownership for bind mounts / volumes
chown -R aska:aska /home/aska

# Drop privileges and run CMD
exec gosu aska "$@"
