#!/bin/sh
# Check publish directory metadata compliance against current ripple baseline
TARGET_RIPPLE=15702
echo "Checking publish directory markdown files against ripple=$TARGET_RIPPLE..."
total=0
failed=0
for file in ./*.md; do
  if [ -f "$file" ]; then
    total=$((total+1))
    echo "  - Checking: $file"
    if grep -q "^last_updated:" "$file"; then
      echo "      OK: last_updated field present"
    else
      echo "      ERROR: missing last_updated field"
      failed=$((failed+1))
    fi
    if grep -q "^ripple:" "$file"; then
      echo "      OK: ripple field present"
      if grep -q "^ripple: $TARGET_RIPPLE" "$file"; then
        echo "      OK: ripple value matches target $TARGET_RIPPLE"
      else
        echo "      ERROR: ripple value does not match target $TARGET_RIPPLE"
        failed=$((failed+1))
      fi
    else
      echo "      ERROR: missing ripple field"
      failed=$((failed+1))
    fi
  fi
done
echo "------------------------------------------"
echo "Total files checked: $total"
echo "Failed checks: $failed"
if [ "$failed" -eq 0 ]; then
  echo "All publish documents metadata aligned to ripple=$TARGET_RIPPLE."
  exit 0
else
  echo "Metadata check NOT passed, please fix errors above."
  exit 1
fi
