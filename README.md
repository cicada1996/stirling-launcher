# Stirling PDF Launcher

A one-click macOS app that starts the local [Stirling PDF](https://github.com/Stirling-Tools/Stirling-PDF)
Docker container and opens its web UI, so you don't have to touch the terminal.

Clicking the app will start Docker Desktop if it isn't running, start the
`stirling-pdf` container if it's stopped, wait for `http://localhost:8080` to
answer, and open it in your browser. If the container is already up it just
opens the browser immediately.

## Build

    ./make-app.sh

This renders `icon.svg` into an `.icns`, assembles `build/Stirling PDF.app`
around `launcher.sh`, ad-hoc code-signs it, and copies the result to
`~/Applications/Stirling PDF.app`. It uses only built-in macOS tools
(`qlmanage`, `iconutil`, `codesign`) — no Xcode required.

The app runs as an `LSUIElement`, so it shows no Dock icon while working; it
reports progress and failures through macOS notifications.

## Requirements

- macOS
- Docker Desktop
- a container named `stirling-pdf` published on port 8080, e.g.

      docker run -d --name stirling-pdf -p 8080:8080 stirlingtools/s-pdf:latest
