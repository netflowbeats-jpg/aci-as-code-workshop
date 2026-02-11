#!/bin/bash
PASS=0; FAIL=0
check() {
  local name="$1" cmd="$2" result
  if result=$(eval "$cmd" 2>&1); then
    echo "  ✅  $name — $result"; ((PASS++))
  else
    echo "  ❌  $name — NOT FOUND"; ((FAIL++))
  fi
}
echo ''
echo "  ACI as Code Workshop — Setup Verification"
echo ''
check "Terraform" "terraform --version | head -1"
check "Git" "git --version"
check "Python" "python3 --version"
check "PyYAML" "python3 -c 'import yaml; print(yaml.__version__)'"
echo ''
if [ "$FAIL" -eq 0 ]; then
  echo "  All $PASS checks passed — ready!"
else
  echo "  $FAIL check(s) failed."
fi
