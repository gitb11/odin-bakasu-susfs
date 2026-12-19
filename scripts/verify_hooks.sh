#!/usr/bin/env bash
set -euo pipefail

KERNEL_DIR="${1:-.}"
cd "$KERNEL_DIR"

fail() {
  echo "[ERROR] $1" >&2
  exit 1
}

echo "[+] Verifying SUSFS v2.1.0 files..."
test -f fs/susfs.c || fail "Missing fs/susfs.c"
test -f include/linux/susfs.h || fail "Missing include/linux/susfs.h"
test -f include/linux/susfs_def.h || fail "Missing include/linux/susfs_def.h"
grep -q '#define SUSFS_VERSION "v2.1.0"' include/linux/susfs.h || fail "Unexpected SUSFS_VERSION in include/linux/susfs.h"

echo "[+] Verifying BakaSU driver integration..."
test -e drivers/kernelsu/Kconfig || fail "Missing drivers/kernelsu/Kconfig"
test -e drivers/kernelsu/Kbuild || fail "Missing drivers/kernelsu/Kbuild"
grep -q 'drivers/kernelsu/Kconfig' drivers/Kconfig || fail "drivers/Kconfig does not source kernelsu/Kconfig"
grep -q 'kernelsu/' drivers/Makefile || fail "drivers/Makefile does not include kernelsu/"

echo "[+] Verifying required SUSFS inline hooks..."
declare -A REQUIRED_HOOKS=(
  ["kernel/sys.c"]="ksu_handle_setresuid"
  ["fs/exec.c"]="ksu_handle_execveat"
  ["fs/open.c"]="ksu_handle_faccessat"
  ["fs/read_write.c"]="ksu_handle_sys_read"
  ["fs/stat.c"]="ksu_handle_stat"
  ["kernel/reboot.c"]="ksu_handle_sys_reboot"
  ["drivers/input/input.c"]="ksu_handle_input_handle_event"
)
for file in "${!REQUIRED_HOOKS[@]}"; do
  sym="${REQUIRED_HOOKS[$file]}"
  grep -q "$sym" "$file" || fail "Missing hook '$sym' in $file"
  echo "  [OK] $file -> $sym"
done

echo "[+] Verifying no incompatible legacy hooks exist..."
declare -A FORBIDDEN_HOOKS=(
  ["fs/read_write.c"]="ksu_vfs_read_hook ksu_init_rc_hook"
  ["drivers/input/input.c"]="ksu_input_hook"
  ["fs/exec.c"]="ksu_execveat_hook"
  ["fs/stat.c"]="ksu_init_rc_hook"
)
for file in "${!FORBIDDEN_HOOKS[@]}"; do
  for sym in ${FORBIDDEN_HOOKS[$file]}; do
    if grep -qw "$sym" "$file"; then
      fail "Found incompatible hook '$sym' in $file"
    fi
  done
done

echo "[+] All BakaSU + SUSFS hook checks passed!"
