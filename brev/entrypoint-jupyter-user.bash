#! /bin/bash
#
# User-level entrypoint for the jupyter service. Sets up Jupyter and runs it.

set -euo pipefail

export HOME="${ITP_TARGET_HOME}"

# Generate JupyterLab user settings (theme, execution timing)
/intro-to-python/brev/jupyter-generate-plugin-settings.bash

mkdir -p /intro-to-python/logs

# Set the preferred directory to the current working directory, which is set by Docker Compose.
ARGS="--ServerApp.preferred_dir=${PWD:-/}"

if [ -n "${1:-}" ]; then
  ARGS="--LabApp.default_url=${1}"
fi

exec python -m jupyter lab ${ARGS}
