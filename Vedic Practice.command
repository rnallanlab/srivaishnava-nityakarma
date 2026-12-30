#!/bin/bash
# Double-click to open Vedic Practice. Runs only on this Mac; nothing is put online.
cd "$(dirname "$0")" || exit 1
URL="http://localhost:8791/"
ours() { curl -s -m 2 "$URL" | grep -q "<title>Vedic Practice</title>"; }
if ! ours; then
  nohup python3 -m http.server 8791 --bind 127.0.0.1 >/dev/null 2>&1 &
  for _ in 1 2 3 4 5 6 7 8 9 10; do ours && break; sleep 0.5; done
fi
if ours; then
  open "$URL"
  echo "Vedic Practice is open in your browser. You can close this window."
else
  echo "Could not start Vedic Practice. Another program may be using port 8791."
fi
