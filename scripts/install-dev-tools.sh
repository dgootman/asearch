#!/usr/bin/env bash
set -euo pipefail

export PATH="$HOME/.local/bin:$PATH"
if ! command -v mise >/dev/null; then
    curl -fsSL https://mise.run | sh
fi

mise trust
mise install
mise run setup
