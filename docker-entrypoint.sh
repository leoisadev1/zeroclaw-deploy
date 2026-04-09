#!/usr/bin/env bash

set -euo pipefail

mkdir -p /zeroclaw-data/.zeroclaw /zeroclaw-data/workspace

if [ ! -f /zeroclaw-data/.zeroclaw/config.toml ]; then
  cp /opt/zeroclaw/config.template.toml /zeroclaw-data/.zeroclaw/config.toml
fi

chmod 700 /zeroclaw-data/.zeroclaw
chmod 600 /zeroclaw-data/.zeroclaw/config.toml || true

export HOME=/zeroclaw-data
export ZEROCLAW_WORKSPACE=/zeroclaw-data/workspace
export ZEROCLAW_GATEWAY_PORT="${ZEROCLAW_GATEWAY_PORT:-${PORT:-42617}}"

if [ -n "${PROVIDER:-}" ] && [ -z "${ZEROCLAW_PROVIDER:-}" ]; then
  export ZEROCLAW_PROVIDER="$PROVIDER"
fi

exec zeroclaw "$@"
