# 22mb Homebrew Tap

Homebrew formulae for tools published under `22mb`.

## Installation

```sh
brew install 22mb/tap/kura
```

Using the qualified `<tap>/<formula>` name scopes Homebrew trust to that single formula without requiring `brew tap` or `brew trust`.

| Formula | Summary |
|---|---|
| [dib](https://github.com/22mb/dib) | macOS menu bar app that switches the input microphone for each app |
| [kura](https://github.com/22mb/kura) | Organize local Git repositories by host and pick one with fuzzy search |

## Updating Formulae

Files in `Formula/` are build outputs rendered from `.github/templates/` by the **Bump formula** workflow (`.github/workflows/bump.yml`); edit the templates, not `Formula/`.

Trigger **Bump formula** from the GitHub Actions tab with a `formula`, an optional `tag` (omitting it picks the latest release), and an optional `dry_run` toggle:

1. Validates the release tag format and rejects releases that are not marked immutable.
2. Downloads every release asset and checks each binary's release attestation, its `.sha256` file, and its build provenance attestation (which must originate from `.github/workflows/release.yml` on `main` using a GitHub-hosted runner).
3. Computes SHA-256 digests from those verified binaries and renders `Formula/<formula>.rb`.
4. Executes `brew audit --strict --online` on Linux, plus `brew install` and `brew test` on every platform the formula supports.
5. Opens a pull request against `main` when the formula changed and `dry_run` is disabled.

Enable `dry_run` to validate template changes or releases without opening a pull request.

### Security Model

- **Read-only execution:** Jobs that download or execute upstream binaries (`generate` and `test`) run with `contents: read` only.
- **Isolated writes and signed commits:** Only the `pull-request` job has write permissions, runs no upstream code, and commits the rendered formula artifact through the GitHub Contents API so GitHub signs the commit.
- **No cross-repo tokens:** Upstream repositories and this tap store no credentials for one another.

## Adding a Formula

The upstream repository (`22mb/<name>`) must publish immutable releases via `.github/workflows/release.yml` on `main` (GitHub-hosted runners) with build provenance attestations and a `<asset>.sha256` file per binary.

1. Create `.github/templates/<name>.rb` using `{{TAG}}` and `{{SHA256_<ASSET>}}` placeholders (where `<ASSET>` is the binary filename uppercased with `-` converted to `_`).
2. Add `<name>` to the `formula` choice list in `.github/workflows/bump.yml`.
3. Run **Bump formula** to generate, test, and open a PR for `Formula/<name>.rb`.

## License

Released under the [MIT License](LICENSE).
