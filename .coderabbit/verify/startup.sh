#!/usr/bin/env bash
# Verify startup: serve the static app on port 3000
nohup python3 -m http.server 3000 > /tmp/web.log 2>&1 &
for i in 1 2 3 4 5 6 7 8 9 10; do curl -sf http://localhost:3000/ >/dev/null && { echo "app ready on :3000"; exit 0; }; sleep 1; done
echo "app did not start"; exit 1
