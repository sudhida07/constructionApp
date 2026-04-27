#!/bin/bash
# Deploy Construction Budget Tracker to a scratch org
set -e

echo "=== Construction Budget Tracker — Scratch Org Deploy ==="

# 1. Authenticate (assumes DevHub already authorized)
echo "[1/5] Creating scratch org..."
sf org create scratch \
  --definition-file config/project-scratch-def.json \
  --set-default \
  --alias ConstructionBudget \
  --duration-days 30

# 2. Deploy metadata
echo "[2/5] Deploying metadata..."
sf project deploy start \
  --source-dir force-app \
  --target-org ConstructionBudget \
  --wait 10

# 3. Run Apex tests
echo "[3/5] Running Apex tests..."
sf apex run test \
  --class-names ConstructionBudgetTest \
  --target-org ConstructionBudget \
  --result-format human \
  --wait 10

# 4. Seed data
echo "[4/5] Loading seed data via anonymous Apex..."
sf apex run \
  --file scripts/seed_data.apex \
  --target-org ConstructionBudget

# 5. Open the org
echo "[5/5] Opening scratch org..."
sf org open --target-org ConstructionBudget

echo "=== Deploy complete. Construction Budget Tracker is live. ==="
