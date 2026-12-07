#!/usr/bin/env bash
# Check-only deploy (nothing is saved to the org). Always run this before deploy.sh.
# Usage: scripts/validate.sh [extra sf flags, e.g. --source-dir force-app/main/default/classes/Foo.cls]
set -euo pipefail
ORG="${SF_TARGET_ORG:-shinkim-dev}"
TEST_LEVEL="${SF_TEST_LEVEL:-RunLocalTests}"
if [ "$#" -eq 0 ]; then set -- --source-dir force-app; fi
sf project deploy validate \
  --target-org "$ORG" \
  --test-level "$TEST_LEVEL" \
  --wait 60 \
  "$@"
