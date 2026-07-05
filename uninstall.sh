#!/usr/bin/env bash
set -euo pipefail

APP_NAME="afterburner"
PREFIX="${PREFIX:-/usr/local}"
BINDIR="${BINDIR:-${PREFIX}/bin}"
DEST="${BINDIR}/${APP_NAME}"

if [[ "${EUID}" -ne 0 ]]; then
  echo "Uninstalling ${APP_NAME} from ${DEST} with sudo..."
  exec sudo PREFIX="${PREFIX}" BINDIR="${BINDIR}" bash "$0"
fi

if [[ -e "${DEST}" ]]; then
  rm -f "${DEST}"
  echo "Removed ${DEST}"
else
  echo "${APP_NAME} is not installed at ${DEST}"
fi