#!/bin/bash

URL="http://localhost:4499"

STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$URL")

echo "Application Health Check"

if [ "$STATUS" -eq 200 ]; then
    echo "Application is UP"
else
    echo "Application is DOWN"
fi
