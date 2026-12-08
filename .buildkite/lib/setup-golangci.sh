#!/usr/bin/env bash
# Install the golangci-lint version pinned by backend CI. Source this after
# setup-go.sh so it lands on the same PATH as the Go toolchain.
set -euo pipefail

GOLANGCI_VERSION="2.14.0"
BIN_DIR="${HOME}/.local/bin"
mkdir -p "${BIN_DIR}"

if [ ! -x "${BIN_DIR}/golangci-lint" ] || ! "${BIN_DIR}/golangci-lint" version 2>&1 | grep -q "${GOLANGCI_VERSION}"; then
  echo "--- Installing golangci-lint ${GOLANGCI_VERSION}"
  curl -fsSL "https://github.com/golangci/golangci-lint/releases/download/v${GOLANGCI_VERSION}/golangci-lint-${GOLANGCI_VERSION}-linux-amd64.tar.gz" -o /tmp/golangci.tar.gz
  tar -C /tmp -xzf /tmp/golangci.tar.gz
  mv "/tmp/golangci-lint-${GOLANGCI_VERSION}-linux-amd64/golangci-lint" "${BIN_DIR}/golangci-lint"
fi

export PATH="${BIN_DIR}:${PATH}"

golangci-lint version
