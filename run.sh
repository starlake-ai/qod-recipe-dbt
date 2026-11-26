#!/usr/bin/env bash
# dbt builds the tables, Quack on Demand serves them.
#   ./run.sh        build, serve, query
#   ./run.sh stop   stop the recipe's gateway
set -euo pipefail
cd "$(dirname "$0")"

RECIPE_TOOL=dbt
RECIPE_LABEL="dbt"
SERVE_TARGET=out/warehouse.duckdb

build_pipeline() {
  # Keep dbt's own files under out/ too.
  export DBT_TARGET_PATH="$PWD/out/dbt/target" DBT_LOG_PATH="$PWD/out/dbt/logs"
  # No usage events from readers' runs, and no .user.yml id written in the repo.
  export DBT_SEND_ANONYMOUS_USAGE_STATS=false
  local dbt=(uv run --quiet dbt --quiet)
  local dirs=(--project-dir pipeline --profiles-dir pipeline)
  "${dbt[@]}" seed "${dirs[@]}"
  "${dbt[@]}" run "${dirs[@]}"
  "${dbt[@]}" test "${dirs[@]}"
}

# shellcheck source=lib/recipe.sh
source lib/recipe.sh
recipe_main "$@"
