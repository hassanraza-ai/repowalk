# RepoWalk CLI for Docker

The Linux x86-64 image packages the command-line executable from [desktop preview 3](https://github.com/hassanraza-ai/repowalk/releases/tag/desktop-v2.1.0-preview.3). The executable reports the workspace version 2.0.0. The desktop GUI is available separately on the release page.

The [public package](https://github.com/users/hassanraza-ai/packages/container/package/repowalk-cli) has two tags, `latest` and `2.1.0-preview.3`. The [publishing job](https://github.com/hassanraza-ai/repowalk/actions/runs/52527428981) verified both pulls. Pin `ghcr.io/hassanraza-ai/repowalk-cli@sha256:971309b905491ba1c152f50c25f93d02728dab5aee99d4d6cbe21e6a485b25c9` for that exact build.

Use the versioned tag to select the preview. On an Apple silicon or other ARM machine, Docker needs Linux AMD64 emulation.

```sh
image=ghcr.io/hassanraza-ai/repowalk-cli:2.1.0-preview.3
docker pull "$image"
docker run --rm "$image" --help
```

From your project directory in a POSIX shell, mount the project read-only. RepoWalk needs an index directory, so this command creates the mount point and keeps the index in memory until the container exits.

```sh
mkdir -p .repowalk
docker run --rm --network none --read-only --user "$(id -u):$(id -g)" \
  --tmpfs /repo/.repowalk:mode=1777 -v "$PWD:/repo:ro" "$image" map .
```

To build from this checkout with no registry credentials, run `bash packaging/cli/build.sh`. It verifies the public archive against the pinned SHA-256, builds `repowalk-cli:local`, then maps the sample project offline. Use the local image name in the command above.
