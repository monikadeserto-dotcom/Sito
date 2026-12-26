#!/bin/zsh
set -e
cd "$(dirname "$0")/Sito web"

if ! command -v python3 >/dev/null 2>&1; then
  echo "Per avviare il sito serve Python 3 installato su questo Mac."
  read -k 1 "?Premi un tasto per chiudere."
  exit 1
fi

PORT=""
SERVER_PID=""
for CANDIDATE in {8000..8010}; do
  if curl -fsS "http://127.0.0.1:$CANDIDATE/" 2>/dev/null | grep -q '<title>Monika'; then
    PORT="$CANDIDATE"
    break
  fi
done

if [[ -z "$PORT" ]]; then
  for CANDIDATE in {8000..8010}; do
    if python3 -c 'import socket,sys; s=socket.socket(); s.settimeout(.2); result=s.connect_ex(("127.0.0.1",int(sys.argv[1]))); s.close(); sys.exit(0 if result else 1)' "$CANDIDATE"; then
      PORT="$CANDIDATE"
      break
    fi
  done

  if [[ -z "$PORT" ]]; then
    echo "Non ho trovato una porta locale libera per avviare il sito."
    read -k 1 "?Premi un tasto per chiudere."
    exit 1
  fi

  python3 -m http.server "$PORT" --bind 127.0.0.1 >/tmp/monika-site-server.log 2>&1 &
  SERVER_PID=$!
  READY="false"
  for i in {1..30}; do
    if curl -fsS "http://127.0.0.1:$PORT/" 2>/dev/null | grep -q '<title>Monika'; then
      READY="true"
      break
    fi
    sleep 0.2
  done
  if [[ "$READY" != "true" ]]; then
    echo "Il server non è riuscito ad avviarsi. Dettagli: /tmp/monika-site-server.log"
    read -k 1 "?Premi un tasto per chiudere."
    exit 1
  fi
fi

open "http://127.0.0.1:$PORT/"
if [[ -n "$SERVER_PID" ]]; then
  wait "$SERVER_PID"
fi
