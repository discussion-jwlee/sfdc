#!/usr/bin/env bash
# Deploy a validation that already passed (quick deploy), so the deploy is exactly what was checked.
# Usage: scripts/deploy.sh <validated job id from scripts/validate.sh>
set -euo pipefail
ORG="${SF_TARGET_ORG:-shinkim-dev}"
JOB_ID="${1:?Usage: scripts/deploy.sh <validated job id> (run scripts/validate.sh first)}"
sf project deploy quick --target-org "$ORG" --job-id "$JOB_ID" --wait 60
