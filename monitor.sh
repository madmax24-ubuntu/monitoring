#!/usr/bin/env bash

LOGFILE="/var/log/monitoring.log"
PROCESS_NAME="sleep"   # временно тестируем на sleep
STATE_FILE="/var/lib/monitoring/${PROCESS_NAME}.pid"
DATE_FMT="+%Y-%m-%d %H:%M:%S"

mkdir -p "$(dirname "$STATE_FILE")"
if [[ ! -f "$LOGFILE" ]]; then
  sudo touch "$LOGFILE"
  sudo chmod 644 "$LOGFILE"
fi

pid=$(pgrep -x "$PROCESS_NAME" || true)

if [[ -n "$pid" ]]; then
  if [[ -f "$STATE_FILE" ]]; then
    old_pid=$(cat "$STATE_FILE" 2>/dev/null || true)
    if [[ "$old_pid" != "$pid" ]]; then
      echo "$(date "$DATE_FMT") - Процесс $PROCESS_NAME перезапущен (PID: $pid, был: ${old_pid:-none})" | sudo tee -a "$LOGFILE" > /dev/null
    fi
  fi
  echo "$pid" > "$STATE_FILE"

  if ! curl -fsS -m 5 "https://test.com/monitoring/test/api" > /dev/null 2>&1; then
    echo "$(date "$DATE_FMT") - Сервер мониторинга недоступен" | sudo tee -a "$LOGFILE" > /dev/null
  fi
fi
