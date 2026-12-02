#!/usr/bin/env bash
# Render the fixtures and check that `enabled: false` leaves every div alone.
set -euo pipefail

cd "$(dirname "$0")"
rsync -a --delete ../_extensions/ _extensions/
quarto render . >/dev/null

# Print the target div of a rendered page.
target_div() {
  sed -n '/id="target"/,/<\/div>/p' "$1"
}

fail=0
if ! target_div _enabled-fixture.html | grep -q 'Source text for Ada'; then
  echo "FAIL: the enabled page did not reuse the source div." >&2
  fail=1
fi
if target_div _enabled-fixture.html | grep -q 'Placeholder text'; then
  echo "FAIL: the enabled page kept the placeholder text." >&2
  fail=1
fi
if ! target_div _disabled-fixture.html | grep -q 'Placeholder text'; then
  echo "FAIL: the disabled page lost the placeholder text." >&2
  fail=1
fi
if target_div _disabled-fixture.html | grep -q 'Source text'; then
  echo "FAIL: the disabled page reused the source div." >&2
  fail=1
fi
if [ "${fail}" -eq 0 ]; then
  echo "OK: the enabled switch works."
fi
exit "${fail}"
