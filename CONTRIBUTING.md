# Contributing

Run `./scripts/check.sh` before opening a PR. Keep the plugin public-API-only: do not patch native File Explorer internals or copy Obsidian source.

## Local check

```bash
npm ci
./scripts/check.sh
```

`./scripts/check.sh` is the one local check: manifest and version rules, a clean `npm ci`, build, tests, Obsidian lint, bundle and privacy scans, the type check and the repository's own community check. It needs Node with npm and `jq`, and checks the working tree, so commit or stash first. Enable the pre-push hook once per clone:

```bash
git config core.hooksPath .githooks
```

After publishing a release, `./scripts/check.sh --release` (needs `gh`) verifies it: tag without `v`, not a draft, the assets and the manifest version.

## Releasing

Only the maintainer, or an agent the maintainer asked to release. With the version bump and the `CHANGELOG.md` section merged to `main`:

```bash
./scripts/release-local.sh 0.1.6 --dry-run   # clean clone of main, version and changelog check, ./scripts/check.sh, checksums; nothing tagged or published
./scripts/release-local.sh 0.1.6             # the same, then tag, GitHub release (main.js, manifest.json, styles.css, SHA256SUMS.txt) and ./scripts/check.sh --release
```

The manually started workflow in `.github/workflows/release.yml` is not used while GitHub Actions is unavailable on this account; the release then carries SHA-256 checksums instead of a build attestation. A published release is never replaced; a fix gets a new version.
