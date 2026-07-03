#!/bin/bash
# Q4: File Access and I/O Investigation

echo "=== OPEN FILES (lsof) ==="
lsof -u foaly 2>/dev/null | head -20 || echo "lsof not available, using /proc"
ls -la /proc/self/fd/

echo "=== FILE DESCRIPTORS ==="
echo "Standard file descriptors: 0(stdin) 1(stdout) 2(stderr)"
ls -la /proc/$$/fd/ 2>/dev/null || ls -la /proc/self/fd/

echo "=== OUTPUT REDIRECTION ==="
echo "This goes to stdout"
echo "This goes to stderr" >&2
echo "=== Redirecting stdout to file ==="
echo "Redirected output" > /tmp/cli-lab/q4_io/redirect_test.txt
cat /tmp/cli-lab/q4_io/redirect_test.txt

echo "=== ERROR REDIRECTION ==="
ls /nonexistent_file 2>/tmp/cli-lab/q4_io/error_log.txt
cat /tmp/cli-lab/q4_io/error_log.txt

echo "=== RESOURCE LIMITS ==="
ulimit -a 2>&1 | head -20

echo "=== I/O STATISTICS ==="
iostat 2>&1 | head -15 || echo "iostat not available"
cat /proc/diskstats | head -5
