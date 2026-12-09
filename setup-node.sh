#!/usr/bin/env -S bash

# script=$(curl -fsS "https://raw.githubusercontent.com/softvisio/scripts/main/setup-node.sh")
# bash <(echo "$script")

set -Eeuo pipefail
trap 'echo "⚠  Error ($0:$LINENO, exit code: $?): $BASH_COMMAND" >&2' ERR

# install common packages
npm install --global \
    npm \
    corepack \
    neovim

# update global packages
npm update --global --dangerously-allow-all-scripts --force

# link packages globally
if [ -d /var/local/softvisio/zcli ]; then
    pushd /var/local/softvisio/zcli
    npm link --dangerously-allow-all-scripts --force
    popd
fi

if [ -d /var/local/corejslib/core ]; then
    pushd /var/local/corejslib/core
    npm link --dangerously-allow-all-scripts --force
    popd
fi

if [ -d /var/local/zdm/ztools ]; then
    pushd /var/local/zdm/ztools
    npm link --dangerously-allow-all-scripts --force
    popd
fi

# clear npm cache
npm cache clean --force
