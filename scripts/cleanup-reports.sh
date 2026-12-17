#!/bin/bash
set -Eeuo pipefail

EVIDENCE_DIR="/opt/devops-bootcamp/documentation/evidence"
KEEP=30

mapfile -t reports < <(
    find "$EVIDENCE_DIR" -maxdepth 1 -type f \
    -name 'health-check-*.txt' -printf '%f\n' | sort -r
)

total=${#reports[@]}

if (( total <= KEEP )); then
    echo "Cleanup complete: $total reports found. Nothing to delete."
    exit 0
fi

for report in "${reports[@]:KEEP}"; do
    rm -- "$EVIDENCE_DIR/$report"
    echo "Deleted: $report"
done

echo "Cleanup complete. Latest $KEEP reports retained."
