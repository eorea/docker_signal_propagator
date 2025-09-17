#!/usr/bin/env bash

# Copyright (c) Eduardo Orea 2025. Licensed under the EUPL-1.2 or later

source functions.sh

if [[ "${SIGNAL}" =~ ^[0-9]+$ ]]; then
  if [[ "${SIGNAL}" -gt 0 && "${SIGNAL}" -lt 32 ]]; then
    SIGNAL=$(kill -l ${SIGNAL})
  else
    echo "Error: Invalid signal number ${SIGNAL}"
    exit 1
  fi
fi
if [[ ! "${SIGNAL}" =~ ^SIG ]]; then
  SIGNAL="SIG${SIGNAL}"
fi
if [[ "${SIGNAL}" == "SIGTERM" || "${SIGNAL}" == "SIGKILL" ]]; then
    echo "Error: ${SIGNAL} signal will not be propagated"
    exit 1
fi

function shutdown() {
    echo "Gracefully shutting down ${0}..."
    exit 0
}

function propagate_signal() {
    local SIGNAL="${1}"
    local CIDS
    CIDS=$(labeled_cid ${LABEL})
    for CID in ${CIDS}; do
        echo "${SIGNAL} propagated to ${CID:0:12}"
        RES=$(docker kill -s "${SIGNAL}" "${CID}")
        if [[ "${RES}" != "${CID}" ]]; then
            echo "Error sending ${SIGNAL} to ${CID:0:12}: ${RES}"
        fi
    done
}

WAIT_PID=$$

trap 'shutdown' SIGTERM
trap 'propagate_signal ${SIGNAL}' ${SIGNAL}

echo -e "Starting ${0}\n\tLabel: ${LABEL}\n\tSignal: ${SIGNAL}"
echo "Listening for ${SIGNAL}..."

while true
do
    sleep 60 &
    WAIT_PID=$!
    wait ${WAIT_PID}
done
