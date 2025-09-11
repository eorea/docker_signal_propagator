function docker_api {
    local URI
    local ARGS=(-s)
    local METHOD=${2:-GET}

    if [[ -n "${3:-}" ]]; then
        ARGS+=(-d "$3")
    fi
    if [[ -z "${DOCKER_HOST}" ]];then
        echo "Error DOCKER_HOST variable not set" >&2
        return 1
    fi
    if [[ $DOCKER_HOST == unix://* ]]; then
        ARGS+=(--unix-socket "${DOCKER_HOST#unix://}")
        URI='http://localhost'
    else
        URI="http://${DOCKER_HOST#*://}"
    fi
    [[ $METHOD = "POST" ]] && ARGS+=(-H 'Content-Type: application/json')
    curl "${ARGS[@]}" -X "${METHOD}" "${URI}$1"
}

function docker_kill {
    local ID="${1?missing id}"
    local SIGNAL="${2?missing signal}"
    docker_api "/containers/${ID}/kill?signal=${SIGNAL}" "POST"
}

function labeled_cid {
    docker_api "/containers/json" | jq -r '.[] | select(.Labels["'"$1"'"])|.Id'
}
