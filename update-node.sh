#!/usr/bin/env -S bash

# script=$(curl -fsS "https://raw.githubusercontent.com/softvisio/scripts/main/update-node.sh")
# bash <(echo "$script")

set -Eeuo pipefail
trap 'echo "⚠  Error ($0:$LINENO, exit code: $?): $BASH_COMMAND" >&2' ERR

die() {
    echo "$1" >&2

    exit 1
}

get_remote_version() {
    fnm list-remote "$@" | tr -d "\r" | tail -n 1 | awk '{ print $1 }'
}

is_installed() {
    fnm list | tr -d "\r" | grep -qE "(^|[[:space:]])$1([[:space:]]|\$)"
}

lts_version=$(get_remote_version --lts --latest) || die "Failed to get latest LTS version"
latest_version=$(get_remote_version --latest) || die "Failed to get latest version"

[[ -n "$lts_version" ]] || die "Failed to get latest LTS version"
[[ -n "$latest_version" ]] || die "Failed to get latest version"

update_lts=0
update_latest=0

is_installed "$lts_version" || update_lts=1
is_installed "$latest_version" || update_latest=1

if ((!update_lts && !update_latest)); then
    echo "LTS: $lts_version"
    echo "Latest: $latest_version"
    echo "Node is up to date"

    exit 0
fi

# latest
if ((update_latest)); then
    echo "Updating latest to $latest_version"

    fnm uninstall latest || true
    fnm install --latest
fi

# lts
if ((update_lts)); then
    echo "Updating LTS to $lts_version"

    # zcli rpc exit || true

    # taskkill //F //IM node.exe || true

    fnm uninstall lts-latest || true
    fnm install --use --lts

    # setup-node
    script=$(curl -fsS "https://raw.githubusercontent.com/softvisio/scripts/main/setup-node.sh")
    bash <(echo "$script")
fi
