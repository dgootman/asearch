#!/usr/bin/env bash
set -e

if ! command -v uv >/dev/null; then
    python -m pip install uv
fi
uv sync --locked

sudo apt update
sudo apt install -y npm
npm install