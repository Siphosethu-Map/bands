#!/bin/bash
# Give Gunicorn a few seconds to boot, then check that the site answers
for i in 1 2 3 4 5 6; do
  code=$(curl -s -o /dev/null -w "%{http_code}" -H "Host: localhost" http://127.0.0.1:8000/ || true)
  if [ "$code" = "200" ]; then
    echo "Site is up"
    exit 0
  fi
  sleep 5
done
echo "Site did not return 200 (last code: $code)"
exit 1