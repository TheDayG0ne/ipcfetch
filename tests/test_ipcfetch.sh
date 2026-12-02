#!/bin/sh
# ipcfetch integration tests.
set -eu

repo=$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)
tool="$repo/ipcfetch"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT HUP INT TERM

mkdir -p "$tmp/logo"
cat > "$tmp/logo/openipc.ascii" <<'EOF'
       .-------.
      /|       |\
     | |       | |
      \|       |/
       '-------'
EOF

cat > "$tmp/fake-ipctool" <<'EOF'
#!/bin/sh
cat <<'YAML'
---
chip:
  model: Test CPU
  vendor: GenuineIntel
  logical_cpus: 2
board:
  type: virtual
  evidence: CPU hypervisor flag
ram:
  total_kb: 12345
firmware:
  version: 1.2.3
  build_id: test-build
usb:
  status: available
YAML
EOF
chmod +x "$tmp/fake-ipctool"

IPCTOOL="$tmp/fake-ipctool" \
IPCFETCH_LOGO="$tmp/logo/openipc.ascii" \
IPCFETCH_TMP="$tmp" \
    sh "$tool" > "$tmp/out"

grep -q 'OpenIPC' "$tmp/out"
grep -q 'CPU:      GenuineIntel Test CPU (2 cores)' "$tmp/out"
grep -q 'Memory:   12345 kB' "$tmp/out"
grep -q 'Machine: virtual' "$tmp/out"
grep -q 'USB:      available' "$tmp/out"

# Missing ipctool binary must fail closed, not crash.
if IPCTOOL="$tmp/missing-ipctool" IPCFETCH_TMP="$tmp" sh "$tool" >/dev/null 2>&1; then
    echo 'ipcfetch accepted a missing ipctool' >&2
    exit 1
fi

echo 'ipcfetch tests: PASS'
