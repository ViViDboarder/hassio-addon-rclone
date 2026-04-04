#! /usr/bin/with-contenv bashio

set +x
set -eo pipefail

function check_encrypted() {
    if tar -xOf "$1" ./backup.json | jq -e 'select(.protected)' > /dev/null ;then
        echo "$1"
    fi
}
export -f check_encrypted


bashio::log.info "Running timegaps..."

TIMEGAPS_RULES=$(bashio::config 'prune.rules')
TIMEGAPS_DELETE=""
if bashio::config.true 'prune.delete'; then
    TIMEGAPS_DELETE="--delete"
fi

if bashio::config.true 'protected_only'; then
    find /backup -name "*.tar" -exec bash -c "check_encrypted {}" \; \
        | timegaps --stdin $TIMEGAPS_DELETE "$TIMEGAPS_RULES"
else
    timegaps $TIMEGAPS_DELETE "$TIMEGAPS_RULES"
fi
