#!/bin/bash
# Q2: Secure Project Workspace Setup

echo "=== CURRENT UMASK ==="
umask

echo "=== CREATING WORKSPACE STRUCTURE ==="
mkdir -p /tmp/project_workspace/{docs,src,config,logs}
ls -laR /tmp/project_workspace/

echo "=== SETTING PERMISSIONS ==="
chmod 750 /tmp/project_workspace/src
chmod 700 /tmp/project_workspace/config
chmod 755 /tmp/project_workspace/docs
chmod 755 /tmp/project_workspace/logs
ls -la /tmp/project_workspace/

echo "=== OWNERSHIP ==="
stat -c "%U:%G %a %n" /tmp/project_workspace/*

echo "=== UMASK DEMONSTRATION ==="
umask 027
touch /tmp/project_workspace/test_umask.txt
ls -la /tmp/project_workspace/test_umask.txt
