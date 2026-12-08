#!/usr/bin/env bash
# Install Node 24 and the pnpm version pinned in web/package.json (via corepack),
# and point the pnpm store at the checkout so Buildkite can cache it. Source this.
set -euo pipefail

NODE_DIR="${HOME}/.local/node"

if [ ! -x "${NODE_DIR}/bin/node" ] || ! "${NODE_DIR}/bin/node" -v | grep -q '^v24\.'; then
  echo "--- Installing Node 24"
  TARBALL="$(curl -fsSL https://nodejs.org/dist/latest-v24.x/ | grep -o 'node-v24[0-9.]*-linux-x64\.tar\.xz' | head -1)"
  if [ -z "${TARBALL}" ]; then
    echo "Could not determine latest Node 24 tarball" >&2
    exit 1
  fi
  curl -fsSL "https://nodejs.org/dist/latest-v24.x/${TARBALL}" -o /tmp/node.tar.xz
  mkdir -p "${NODE_DIR}"
  tar -C "${NODE_DIR}" --strip-components=1 -xJf /tmp/node.tar.xz
fi

export PATH="${NODE_DIR}/bin:${PATH}"
# Keep the pnpm store inside the checkout so it can be cached between builds.
export npm_config_store_dir="${PWD}/.cache/pnpm-store"
mkdir -p "${npm_config_store_dir}"

corepack enable

node -v
