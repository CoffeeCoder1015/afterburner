#!/usr/bin/env bash
set -euo pipefail

APP_NAME="afterburner"
PREFIX="${PREFIX:-/usr/local}"
BINDIR="${BINDIR:-${PREFIX}/bin}"
DEST="${BINDIR}/${APP_NAME}"

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" >/dev/null 2>&1 && pwd)"
SOURCE="${SCRIPT_DIR}/${APP_NAME}"

if [[ ! -f "${SOURCE}" ]]; then
  echo "Error: ${APP_NAME} script not found at ${SOURCE}"
  exit 1
fi

if [[ "${EUID}" -ne 0 ]]; then
  echo "Installing ${APP_NAME} to ${DEST} with sudo..."
  exec sudo PREFIX="${PREFIX}" BINDIR="${BINDIR}" bash "$0"
fi

install -d -m 755 "${BINDIR}"
install -m 755 "${SOURCE}" "${DEST}"

echo "Installed ${APP_NAME} to ${DEST}"
echo
echo "Try:"
echo "  ${APP_NAME} status"
echo "  ${APP_NAME} boost"
echo "  ${APP_NAME} cruise"