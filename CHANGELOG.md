# Changelog

## 1.1.4

Points the Action at opencomplai 0.22.0.

- Runs `opencomplai check` through `uvx`, pinned to `opencomplai==0.22.0`.

## 1.1.3

Points the Action at opencomplai 0.21.0.

- Runs `opencomplai check` through `uvx`, pinned to `opencomplai==0.21.0`. With `with-gaps: "true"` (or
  `--with-gaps` in `args`), the artifact now carries a `controls` block even without an evidence vault.

## 1.1.2

Still runs opencomplai 0.20.0.

- When `uvx` cannot install the package (a release not on the index yet, a bad `install-from` spec), the
  `check` step now fails with an error annotation, even with `fail-on-error: "false"`. Before, the job
  passed and only warned "push skipped: opencomplai check wrote no artifact".

## 1.1.1

Points the Action at opencomplai 0.20.0.

- Runs `opencomplai check` through `uvx`, pinned to `opencomplai==0.20.0`.
- `setup-uv` runs without its cache: the Action no longer warns "No file matched" in repositories without Python
  lockfiles, and no longer hashes every file of a large repository before the check.

## 1.1.0

Points the Action at opencomplai 0.19.0 and adds publishing to the dashboard.

- Runs `opencomplai check` through `uvx`, pinned to `opencomplai==0.19.0`.
- New `push`, `push-kind` and `dashboard-url` inputs publish the artifact with `opencomplai push`
  after the check. A failed or skipped upload warns and never changes the gate.

## 1.0.5

Points the Action at opencomplai 0.18.1.

- Runs `opencomplai check` through `uvx`, pinned to `opencomplai==0.18.1`.

## 1.0.4

Points the Action at opencomplai 0.18.0.

- Runs `opencomplai check` through `uvx`, pinned to `opencomplai==0.18.0`.

## 1.0.3

Points the Action at opencomplai 0.17.0.

- Runs `opencomplai check` through `uvx`, pinned to `opencomplai==0.17.0`.

## 1.0.2

Points the Action at opencomplai 0.16.0.

- Runs `opencomplai check` through `uvx`, pinned to `opencomplai==0.16.0`.

## 1.0.1

Points the Action at opencomplai 0.15.0.

- Runs `opencomplai check` through `uvx`, pinned to `opencomplai==0.15.0`.

## 1.0.0

First release as a standalone repository, for the GitHub Marketplace.

- Runs `opencomplai check` through `uvx`, pinned to `opencomplai==0.13.1`.
- Sticky pull request comment, workflow artifact, optional SARIF upload, `strict` preset.
