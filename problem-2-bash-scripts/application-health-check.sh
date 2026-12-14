
#!/bin/bash

# Application Health Checker

URL="${1:-https://example.com}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_FILE="$SCRIPT_DIR/application-health.log"

echo "================================"
echo "     APPLICATION HEALTH CHECK"
echo "================================"

HTTP_CODE=$(curl -L -s -o /dev/null -w "%{http_code}" --connect-timeout 5 --max-time 10 "$URL")
RESULT=$?

if [ "$RESULT" -eq 0 ] && [ "$HTTP_CODE" -ge 200 ] && [ "$HTTP_CODE" -lt 400 ]; then
    STATUS="UP"
    echo "Application Status: UP"
    echo "HTTP Status Code: $HTTP_CODE"
else
    STATUS="DOWN"
    echo "Application Status: DOWN"
    echo "HTTP Status Code: ${HTTP_CODE:-000}"
fi

echo "$(date '+%Y-%m-%d %H:%M:%S') | $URL | $STATUS | HTTP $HTTP_CODE" >> "$LOG_FILE"

echo "Result saved to $LOG_FILE"
