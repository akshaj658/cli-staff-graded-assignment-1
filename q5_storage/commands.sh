#!/bin/bash
# Q5: Storage Health Assessment

echo "=== AVAILABLE STORAGE DEVICES ==="
lsblk 2>&1 || ls -la /dev/sd* /dev/vd* /dev/nvme* 2>/dev/null

echo "=== MOUNTED FILE SYSTEMS ==="
df -h
mount | head -20

echo "=== DISK USAGE STATISTICS ==="
du -sh /* 2>/dev/null | sort -rh | head -10

echo "=== INODE UTILIZATION ==="
df -i

echo "=== STORAGE HEALTH ==="
dmesg | grep -i "error\|fail\|I/O\|sda\|nvme" | head -10 || echo "No critical storage errors found"

echo "=== PARTITION INFO ==="
fdisk -l 2>/dev/null | head -30 || lsblk -f
