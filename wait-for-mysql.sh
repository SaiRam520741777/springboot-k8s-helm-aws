#!/bin/bash

echo "🌿 Waiting for MySQL to be ready..."

MAX_RETRIES=30
RETRY_COUNT=0

# Loop until MySQL is reachable
until nc -z mysql-db 3306|| [ $RETRY_COUNT -eq $MAX_RETRIES ]; do
  echo "⏳ MySQL is unavailable - sleeping ($RETRY_COUNT/$MAX_RETRIES)"
  sleep 2
  RETRY_COUNT=$((RETRY_COUNT+1))
done

if [ $RETRY_COUNT -eq $MAX_RETRIES ]; then
  echo "❌ MySQL did not start in time. Exiting."
  exit 1
fi

echo "✅ MySQL is up - starting application"
echo "🚀 Launching Spring Boot application..."

exec java -jar app.jar