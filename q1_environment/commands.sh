#!/bin/bash
# Q1: Linux Environment Verification

echo "=== USERNAME AND GROUPS ==="
whoami
id
groups

echo "=== CURRENT SHELL ==="
echo $SHELL
echo $0

echo "=== CURRENT WORKING DIRECTORY ==="
pwd

echo "=== FILES IN WORKSPACE ==="
ls -la

echo "=== NETWORK CONNECTIVITY ==="
ping -c 3 8.8.8.8
ip addr show | head -15
