#!/bin/sh
set -e

mkdir -p /pcaps

echo Starting tcpdump on client container...
tcpdump -i eth0 -w /pcaps/client.pacp &
TCPDUMP_PID=$!

sleep 5

echo Starting HTTP requests from client to server...
while true; do
    curl -s http://server/ > /dev/null || echo "Request failed"
    sleep 2
done

kill "" 2>/dev/null || true
