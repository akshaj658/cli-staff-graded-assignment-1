#!/bin/bash
# Q3: File System and Link Analysis

cd /tmp
echo "=== CREATING ORIGINAL FILE ==="
echo "This is the original file content for link analysis" > original_file.txt
cat original_file.txt

echo "=== INODE OF ORIGINAL ==="
ls -li original_file.txt

echo "=== CREATING HARD LINK ==="
ln original_file.txt hard_link.txt
ls -li original_file.txt hard_link.txt

echo "=== CREATING SYMBOLIC LINK ==="
ln -s original_file.txt sym_link.txt
ls -li original_file.txt hard_link.txt sym_link.txt

echo "=== CONTENT AFTER ORIGINAL DELETION ==="
cp original_file.txt original_backup.txt
rm original_file.txt
echo "--- Hard link still works:"
cat hard_link.txt
echo "--- Symlink is broken:"
cat sym_link.txt 2>&1 || echo "Broken symlink - as expected"

echo "=== METADATA WITH STAT ==="
stat hard_link.txt
stat sym_link.txt 2>&1 || true

echo "=== RESTORING FROM HARD LINK ==="
cp hard_link.txt original_restored.txt
ls -li hard_link.txt original_restored.txt
