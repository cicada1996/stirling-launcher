#!/bin/bash
# Launcher for the local Stirling PDF container: makes sure Docker and the
# container are running, then opens the web UI in the default browser.
export PATH="/usr/local/bin:/opt/homebrew/bin:$PATH"
URL="http://localhost:8080"

up() { curl -s -o /dev/null --max-time 1 "$URL"; }

if up; then
    open "$URL"
    exit 0
fi

osascript -e 'display notification "Starting Stirling PDF — this can take a moment…" with title "Stirling PDF"' || true

if ! docker info >/dev/null 2>&1; then
    open -a Docker
    for _ in $(seq 1 60); do
        docker info >/dev/null 2>&1 && break
        sleep 2
    done
fi

docker start stirling-pdf >/dev/null 2>&1

for _ in $(seq 1 60); do
    up && break
    sleep 1
done

if up; then
    open "$URL"
else
    osascript -e 'display alert "Stirling PDF did not start" message "Check Docker Desktop and the stirling-pdf container (docker logs stirling-pdf)."'
fi
