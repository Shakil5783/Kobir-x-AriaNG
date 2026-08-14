# Kobir-x-AriaNG
# AriaNG Railway

AriaNG + aria2 deployed on Railway.

## Features

- AriaNG web interface
- aria2 RPC
- HTTP/HTTPS downloads
- Torrent support
- Multiple downloads
- Persistent download directory when Railway Volume is attached

## Railway

Deploy this repository from GitHub.

Railway will automatically detect the Dockerfile.

Generate a public domain from:

Service → Settings → Networking → Generate Domain

## Persistent Storage

Create a Railway Volume and mount it at:

/data

This keeps downloads and aria2 session data persistent across deployments.

## Security

Do not expose aria2 RPC port 6800 publicly.

AriaNG communicates with aria2 inside the container.
