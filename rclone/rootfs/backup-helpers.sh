#! /usr/bin/with-contenv bash
# Shared helpers for working with Home Assistant backup archives.
# Sourced by run_rclone.sh and run_timegaps.sh.

# check_protected <archive>
# Prints the archive path if the backup it contains is protected.
check_protected() {
    if tar -xOf "$1" ./backup.json 2>/dev/null \
        | jq -e '.protected == true' > /dev/null; then
        echo "$1"
    fi
}

# list_protected
# Prints the path of every protected backup archive found in /backup,
# one per line.
list_protected() {
    find /backup -name "*.tar" -print0 | while IFS= read -r -d '' archive; do
        check_protected "$archive"
    done
}