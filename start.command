#!/bin/bash
# Double-click this file on Mac to start the local server.
# For iPhone without Mac running → use Netlify Drop (see below).

cd "$(dirname "$0")"
PORT=8080
LOCAL_IP=$(ipconfig getifaddr en0 2>/dev/null || ipconfig getifaddr en1 2>/dev/null || echo "unknown")

echo "======================================"
echo "  💪 Fit Tracker — Local Server"
echo "======================================"
echo ""
echo "  Open on THIS Mac:"
echo "  → http://localhost:$PORT/index.html"
echo ""
echo "  Open on iPhone / Android (same WiFi):"
echo "  → http://$LOCAL_IP:$PORT/index.html"
echo ""
echo "  ⚠️  Phone needs Mac running for this URL."
echo "  For always-on iPhone PWA → use Netlify Drop:"
echo "  1. Go to https://app.netlify.com/drop"
echo "  2. Drag the 'natural-plan' folder there"
echo "  3. Get a free HTTPS URL instantly"
echo "  4. Open on iPhone → Share → Add to Home Screen"
echo "  5. Works forever, Mac off, data stays on phone."
echo ""
echo "  Press Ctrl+C to stop."
echo "======================================"

python3 -m http.server $PORT
