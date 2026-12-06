#!/usr/bin/env bash
# Sentinel V1 sim – launch ArduPilot SITL with the Gazebo JSON backend.
# Run in its own terminal (or use start_sim.sh, which opens one).
#
# The extra --out=udp:127.0.0.1:14550 is for MAVROS (the ROS launch file
# listens on that port with fcu_url=udp://:14550@).
#
# Optional: set GCS_IP to also send MAVLink to a ground station (Mission
# Planner, QGroundControl) on another machine, e.g. the Windows host of a VM:
#   GCS_IP=<its LAN IP> bash start_sitl.sh

set -euo pipefail

ARDUPILOT_DIR="${ARDUPILOT_HOME:-$HOME/ardupilot}"
cd "$ARDUPILOT_DIR/Tools/autotest"

GCS_OUT=()
if [[ -n "${GCS_IP:-}" ]]; then
    GCS_OUT=(--out="${GCS_IP}:14550")
fi

exec sim_vehicle.py \
    -v ArduCopter \
    -f gazebo-iris \
    --model JSON \
    --console \
    --out=127.0.0.1:14555 \
    ${GCS_OUT[@]+"${GCS_OUT[@]}"} \
    --out=udp:127.0.0.1:14550
