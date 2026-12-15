#! /usr/bin/with-contenv bashio

set +x
set -eo pipefail

bashio::log.info "Running rclone..."

SYNC_COMMAND=$(bashio::config 'sync_command')
DESTINATION=$(bashio::config 'destination')

FILTER='{"IncludeRule": ["*.tar"]}'
if bashio::config.true 'protected_only'; then
  PROTECTED_NAMES='[]'
  while IFS= read -r archive; do
    if tar -xOf "$archive" ./backup.json 2>/dev/null | jq -e 'any(.[]; .protected)' >/dev/null; then
      PROTECTED_NAMES=$(jq --arg name "$(basename "$archive")" '. + [$name]' <<<"$PROTECTED_NAMES")
    fi
  done < <(find /backup -name "*.tar")
  FILTER="{\"IncludeRule\": $PROTECTED_NAMES}"
fi

bashio::log.info "Filter: $FILTER"


# Maybe add the username and password
if bashio::config.has_value 'credentials.username' && bashio::config.has_value 'credentials.password'; then
  rclone_flags+=("--rc-user" "$(bashio::config 'credentials.username')")
  rclone_flags+=("--rc-pass" "$(bashio::config 'credentials.password')")
fi

rclone rc "${rclone_flags[@]}" "sync/$SYNC_COMMAND" srcFs=/backup "dstFs=$DESTINATION" _async=true _filter="$FILTER"
