#!/usr/bin/env bash
set -euo pipefail

THEME_NAME="hugo-bearblog"
ARCHIVE_URL="https://github.com/janraasch/hugo-bearblog/archive/refs/heads/master.tar.gz"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
THEMES_DIR="${REPO_ROOT}/themes"
TARGET_DIR="${THEMES_DIR}/${THEME_NAME}"

TMP_DIR="$(mktemp -d)"
cleanup() {
  rm -rf "${TMP_DIR}"
}
trap cleanup EXIT

curl -L "${ARCHIVE_URL}" -o "${TMP_DIR}/theme.tar.gz"
mkdir -p "${TMP_DIR}/extract"
tar -xzf "${TMP_DIR}/theme.tar.gz" -C "${TMP_DIR}/extract" --strip-components=1

rm -rf "${TARGET_DIR}"
mkdir -p "${TARGET_DIR}"
cp -R "${TMP_DIR}/extract/." "${TARGET_DIR}"

printf "Updated %s in %s\n" "${THEME_NAME}" "${TARGET_DIR}"
