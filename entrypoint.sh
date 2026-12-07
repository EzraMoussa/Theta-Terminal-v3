#!/bin/bash
set -e

# wipe old state
rm -rf ./logs ./config.toml ./config.json ./lib creds.txt ThetaTerminalv3.jar

if [[ -n "${THETADATA_API_KEY//[[:space:]]/}" ]]; then
  echo "Authenticating with THETADATA_API_KEY..."
else
  # unset blank value so Theta Terminal falls back to creds.txt
  unset THETADATA_API_KEY
  if [[ -z "$THETA_V3_USER" || -z "$THETA_V3_PASS" ]]; then
    echo "Error: Set THETADATA_API_KEY or both THETA_V3_USER and THETA_V3_PASS"
    exit 1
  fi
  printf '%s\n%s\n' "$THETA_V3_USER" "$THETA_V3_PASS" > creds.txt
  chmod 600 creds.txt
fi

# default to official stable link if not provided
JAR_URL="${THETA_V3_JAR_URL:-https://downloads.thetadata.us/ThetaTerminalv3.jar}"

echo "Downloading ThetaTerminalv3.jar from $JAR_URL..."
curl -fsSL -o ThetaTerminalv3.jar "$JAR_URL"

exec java -jar ThetaTerminalv3.jar "$@"
