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

echo "Listing Cloud SQL instances without a maintenance window in project: ${PROJECT_ID}..."

gcloud sql instances list \
  --project="${PROJECT_ID}" \
  --filter="instanceType=CLOUD_SQL_INSTANCE AND (-settings.maintenanceWindow.day:* OR settings.maintenanceWindow.day=0)" \
  --format="table(name, databaseVersion, region, settings.tier)"
