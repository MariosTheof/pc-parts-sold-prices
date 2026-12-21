#!/usr/bin/env bash
# Call one pcprice.watch MCP tool over plain HTTP and print its JSON result.
# Usage: pcprice.sh <tool> '<json arguments>'
#   pcprice.sh get_used_price '{"model":"rtx 3080","country":"DE"}'
set -euo pipefail
tool="${1:?tool name, e.g. get_used_price}"
args="${2:-{\}}"
body=$(printf '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"%s","arguments":%s}}' "$tool" "$args")
resp=$(curl -fsS --max-time 30 \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json, text/event-stream' \
  -A 'pcprice-skill/1.0' \
  https://www.pcprice.watch/check/mcp -d "$body")
if command -v python3 >/dev/null 2>&1; then
  printf '%s' "$resp" | python3 -c '
import sys, json
d = json.load(sys.stdin)
if "error" in d:
    print(json.dumps(d["error"])); sys.exit(1)
r = d["result"]
if r.get("isError"):
    print("error: " + r["content"][0]["text"]); sys.exit(1)
print(json.dumps(r.get("structuredContent") or json.loads(r["content"][0]["text"]), indent=2))'
else
  printf '%s\n' "$resp"
fi
