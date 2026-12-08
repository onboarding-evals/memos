#!/usr/bin/env bash
# Install the Go toolchain pinned in go.mod and point the module/build caches at
# the checkout so Buildkite can cache them between builds. Source this file.
set -euo pipefail

GO_VERSION="1.27.4"
INSTALL_ROOT="${HOME}/.local"

if [ ! -x "${INSTALL_ROOT}/go/bin/go" ] || ! "${INSTALL_ROOT}/go/bin/go" version | grep -q "go${GO_VERSION} "; then
  echo "--- Installing Go ${GO_VERSION}"
  mkdir -p "${INSTALL_ROOT}"
  curl -fsSL "https://go.dev/dl/go${GO_VERSION}.linux-amd64.tar.gz" -o /tmp/go.tar.gz
  rm -rf "${INSTALL_ROOT}/go"
  tar -C "${INSTALL_ROOT}" -xzf /tmp/go.tar.gz
fi

export PATH="${INSTALL_ROOT}/go/bin:${HOME}/go/bin:${PATH}"
export GOMODCACHE="${PWD}/.cache/go-mod"
export GOCACHE="${PWD}/.cache/go-build"
mkdir -p "${GOMODCACHE}" "${GOCACHE}"

go version
