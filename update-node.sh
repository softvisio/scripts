#!/usr/bin/env -S bash

# script=$(curl -fsS "https://raw.githubusercontent.com/softvisio/scripts/main/update-node.sh")
# bash <(echo "$script")

set -Eeuo pipefail
trap 'echo "⚠  Error ($0:$LINENO, exit code: $?): $BASH_COMMAND" >&2' ERR

fnm uninstall lts-latest
fnm install --use --lts

script=$(curl -fsS "https://raw.githubusercontent.com/softvisio/scripts/main/setup-node.sh")
bash <(echo "$script")
