#!/usr/bin/env bash
# C2G 入口演示。
# 运行：cd omostation-c2g && uv run bash examples/c2g_demo.sh
set -euo pipefail
echo "== c2g CLI =="
uv run c2g --help | head -30
echo
echo "== c2g MCP 入口 =="
uv run c2g-mcp --help | head -20 || true
