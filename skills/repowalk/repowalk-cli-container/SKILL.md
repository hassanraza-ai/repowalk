---
name: repowalk-cli-container
description: Use when building, testing or publishing the RepoWalk Linux CLI image through GitHub Container Registry.
---

# Shipping the offline CLI

1. Confirm the Linux archive and source commit on the intended fork. Update the release tag, full commit and SHA-256 together in `packaging/cli/build.sh`. Check that the CLI and core match the version being advertised. The CLI workspace version and release tag may differ.
2. Use `bash packaging/cli/build.sh` to test the pinned runtime with only the CLI and license in the build context. The packaged CLI creates a repository index even for `map`. Test it offline with a temporary writable cache and a read-only project. Work as an unprivileged UID that can read the project.
3. Publish only on request. Use the scoped GitHub Actions token, label the source repository, and verify the pulled version matches the local image ID before tagging latest. Record the digest for exact pulls.
4. Check the registry visibility separately. A public source repository can be linked to a private container. Making a GitHub container public is irreversible. Obtain the owner's choice before changing visibility.
