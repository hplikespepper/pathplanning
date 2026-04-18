#!/usr/bin/env bash

# Source this file from the repository root or any subdirectory:
#   source /path/to/plant2/env.sh

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  echo "Use: source env.sh"
  exit 1
fi

_plant2_env_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

export WORK_DIR="${_plant2_env_dir}"
export CARLA_ROOT="${WORK_DIR}/carla"
export SCENARIO_RUNNER_ROOT="${WORK_DIR}/scenario_runner_autopilot"
export LEADERBOARD_ROOT="${WORK_DIR}/leaderboard_autopilot"

_plant2_pythonpath="${CARLA_ROOT}/PythonAPI/carla:${LEADERBOARD_ROOT}:${SCENARIO_RUNNER_ROOT}:${WORK_DIR}/PlanT:${WORK_DIR}/carla_garage"

if [[ -n "${PYTHONPATH:-}" ]]; then
  export PYTHONPATH="${_plant2_pythonpath}:${PYTHONPATH}"
else
  export PYTHONPATH="${_plant2_pythonpath}"
fi

unset _plant2_env_dir
unset _plant2_pythonpath
