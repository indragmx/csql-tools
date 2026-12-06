#!/usr/bin/env bash
set -euo pipefail

# --- PROJECT ID RESOLUTION ---
# 1. Check if passed as a command-line argument (e.g., ./script.sh my-project-id)
# 2. Check if a PROJECT_ID environment variable is already exported
# 3. Fallback to the active gcloud config project
PROJECT_ID="${1:-${PROJECT_ID:-$(gcloud config get-value project 2>/dev/null || true)}}"

if [[ -z "${PROJECT_ID}" ]]; then
  echo "❌ Error: Project ID could not be determined."
  echo "Please specify it using one of the following methods:"
  echo "  1. Pass it as an argument:  $0 <project-id>"
  echo "  2. Export the variable:     export PROJECT_ID=\"<project-id>\" && $0"
  echo "  3. Set your active gcloud:  gcloud config set project <project-id>"
  exit 1
fi

# Configuration
MAINT_DAY="MONDAY"          # Monday in UTC
MAINT_HOUR="0"              # 07:00 AM UTC+7 converted to UTC (00:00)
MAINT_CHANNEL="production"  # 'production' corresponds to Week 2 rollout

echo "Using GCP Project: ${PROJECT_ID}"
echo "Fetching instances without a maintenance window..."
echo "----------------------------------------------------"

# Retrieve instances
INSTANCES=$(gcloud sql instances list \
  --project="${PROJECT_ID}" \
  --filter="instanceType=CLOUD_SQL_INSTANCE AND (-settings.maintenanceWindow.day:* OR settings.maintenanceWindow.day=0)" \
  --format="value(name)")

if [[ -z "${INSTANCES}" ]]; then
  echo "No Cloud SQL instances found without a maintenance window."
  exit 0
fi

echo "The following instances will be updated to Week 2 (Monday 07:00 AM UTC+7):"
echo "${INSTANCES}"
echo "----------------------------------------------------"

# Arrays to keep track of status
FAILED_INSTANCES=()
SUCCESS_COUNT=0

# Loop through each instance
for INSTANCE in ${INSTANCES}; do
  echo "Updating maintenance window for instance: ${INSTANCE}..."
  
  # Run the update command and check its exit status
  if gcloud sql instances patch "${INSTANCE}" \
    --project="${PROJECT_ID}" \
    --maintenance-window-day="${MAINT_DAY}" \
    --maintenance-window-hour="${MAINT_HOUR}" \
    --maintenance-release-channel="${MAINT_CHANNEL}" \
    --quiet; then
    
    echo "Successfully updated ${INSTANCE}."
    ((SUCCESS_COUNT++))
  else
    echo "⚠️ ERROR: Failed to update ${INSTANCE}. Continuing to next instance..."
    FAILED_INSTANCES+=("${INSTANCE}")
  fi
  echo "----------------------------------------------------"
done

# Output execution summary
echo "Execution Summary:"
echo "✅ Successfully updated: ${SUCCESS_COUNT} instance(s)"

if [ ${#FAILED_INSTANCES[@]} -ne 0 ]; then
  echo "❌ Failed to update the following ${#FAILED_INSTANCES[@]} instance(s):"
  for FAILED in "${FAILED_INSTANCES[@]}"; do
    echo "   - ${FAILED}"
  done
  # Exit with a non-zero code to indicate partial failure
  exit 1
else
  echo "🎉 All eligible instances updated successfully!"
fi
