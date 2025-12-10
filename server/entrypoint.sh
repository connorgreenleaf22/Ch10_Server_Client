#!/bin/sh
set -e

mkdir -p /pcaps

echo Starting tcpdump on server container...
tcpdump -i eth0 -w /pcaps/server.pcap &
TCPDUMP_PID=$!

echo Starting Apache httpd...
httpd-foreground

kill "" 2>/dev/null || true
