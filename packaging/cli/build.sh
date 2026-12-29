#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
tag=desktop-v2.1.0-preview.3
revision=e1336f2d61bf4ef01f426819a95bed58ec4748ef
checksum=9537d8a128099f8bef759fd1b6b9a02cafae6c10901f5204c0a81c67663b5e4a
name=RepoWalk-linux-x86_64
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
archive=${1:-"$tmp/$name.tar.gz"}
if [[ $# -eq 0 ]]; then
  curl -fsSL --retry 3 "https://github.com/hassanraza-ai/repowalk/releases/download/$tag/$name.tar.gz" -o "$archive"
fi
printf '%s  %s\n' "$checksum" "$archive" | sha256sum -c -
tar -xzf "$archive" -C "$tmp" "$name/repowalk" "$name/LICENSE"
chmod 755 "$tmp/$name/repowalk"
docker build --platform linux/amd64 -f packaging/cli/Dockerfile \
  --label "org.opencontainers.image.revision=$revision" \
  --label "org.opencontainers.image.version=${tag#desktop-v}" \
  --tag repowalk-cli:local "$tmp/$name"
docker run --rm --network none repowalk-cli:local --version
# Keep the project read-only. RepoWalk writes its index into this temporary cache.
mkdir -p "$tmp/sample/.repowalk"
cp fixtures/sample/*.rs fixtures/sample/*.py "$tmp/sample/"
chmod -R a+rX "$tmp/sample"
docker run --rm --network none --read-only \
  --tmpfs /repo/.repowalk:mode=1777 -v "$tmp/sample:/repo:ro" \
  repowalk-cli:local map . | tee "$tmp/map.txt"
grep -F 'Entrypoints (2): main.rs, tool.py' "$tmp/map.txt"
