#!/bin/sh

# Jalankan lightpanda serve di background
/bin/lightpanda serve --host 0.0.0.0 --port 9222 --log-level info &

# Jalankan supergateway
npx -y supergateway \
  --stdio "lightpanda mcp" \
  --outputTransport streamableHttp \
  --stateful --sessionTimeout 180000 \
  --port 9221
