#!/usr/bin/env bash
# Install the buf CLI used for proto lint/format checks. Source this file.
set -euo pipefail

BUF_VERSION="1.76.0"
BIN_DIR="${HOME}/.local/bin"
mkdir -p "${BIN_DIR}"

if [ ! -x "${BIN_DIR}/buf" ] || ! "${BIN_DIR}/buf" --version 2>&1 | grep -q "${BUF_VERSION}"; then
  echo "--- Installing buf ${BUF_VERSION}"
  curl -fsSL "https://github.com/bufbuild/buf/releases/download/v${BUF_VERSION}/buf-Linux-x86_64" -o "${BIN_DIR}/buf"
  chmod +x "${BIN_DIR}/buf"
fi

export PATH="${BIN_DIR}:${PATH}"

buf --version
