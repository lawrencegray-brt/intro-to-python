#! /bin/bash
#
# Entrypoint for the jupyter service. Runs as root, then switches to user.

set -euo pipefail

# Switch to user and run user-level entrypoint
exec gosu "${ITP_TARGET_USER}" /intro-to-python/brev/entrypoint-jupyter-user.bash "$@"
