# ZeroClaw Railway Template

This repository contains a production-ready Railway deployment wrapper for `zeroclaw-labs/zeroclaw`.

## Stack

- Thin Railway wrapper image built from `ghcr.io/zeroclaw-labs/zeroclaw:debian`
- One public Railway app service for the dashboard and gateway
- One persistent Railway volume mounted at `/zeroclaw-data`
- Railway public domain on the ZeroClaw gateway port

## Template Goal

This template is meant to be the cleanest "deploy ZeroClaw on Railway" path:

- upstream ZeroClaw image with a minimal Railway-specific wrapper
- persistent config and workspace storage
- public dashboard and gateway access
- minimal required setup for first boot
- no junk sidecars or speculative services

## Runtime Shape

- `zeroclaw`
  - Source: local `Dockerfile` built from `ghcr.io/zeroclaw-labs/zeroclaw:debian`
  - Public domain on port `42617`
  - Volume mounted at `/zeroclaw-data`
  - Healthcheck path: `/health`

## Key Variables

- `API_KEY`
  - User-provided LLM provider key
  - Provisioned with a placeholder and then cleared in the template editor so Railway asks for it at deploy time
- `ZEROCLAW_PROVIDER=openrouter`
- `PORT=42617`
- `ZEROCLAW_GATEWAY_PORT=42617`

## Notes

- ZeroClaw persists config and workspace state under `/zeroclaw-data`
- The dashboard is served from the same gateway service
- The template intentionally starts simple: one service, one volume, one domain
- The wrapper exists to make first-boot persistence reliable on Railway volumes
- Users can add channels, tunnels, and hardware integrations after first boot
