# dijkstrasoftware/homebrew-tap

Homebrew formulae for my tools.

> **Note:** This tap moved to
> <https://github.com/dijkstrasoftware/homebrew-tap>, and the `masthead` CLI
> moved to <https://github.com/dijkstrasoftware/masthead-cli>.

## Install

```sh
brew install dijkstrasoftware/tap/masthead
```

(or, in two steps:)

```sh
brew tap dijkstrasoftware/tap
brew install masthead
```

## Formulae

- **masthead** — local preview and packaging for
  [Masthead](https://masthead.site) themes. Build a theme, run
  `masthead preview` to see it live, `masthead validate` to check it, and
  `masthead package` to produce an installable zip.
  Source: <https://github.com/dijkstrasoftware/masthead-cli>

  ```sh
  brew install dijkstrasoftware/tap/masthead          # latest release
  brew install --HEAD dijkstrasoftware/tap/masthead   # track main
  ```

- **protolith** — work on a [Protolith](https://protolith.systems) site from
  the command line, with the studio Assistant's tools, for people and agents
  (Claude Code and others). `protolith login`, `protolith connect <app>`, then
  `protolith instructions` and `protolith call <tool>`; `man protolith` has the
  rest. Prebuilt for macOS and Linux.
  Source: <https://github.com/dijkstrasoftware/protolith-cli>

  ```sh
  brew install dijkstrasoftware/tap/protolith
  ```

## Releasing a new version

**protolith** releases itself: a `v<X.Y.Z>` tag on `protolith-cli` runs
GoReleaser, which writes `Formula/protolith.rb` here. Don't edit it by hand.

**masthead**, by hand:

1. Bump `@version` in `mix.exs` and tag the release on `masthead-cli`:
   ```sh
   git tag v<X.Y.Z> && git push origin v<X.Y.Z>
   ```
2. Compute the tarball checksum:
   ```sh
   curl -sL https://github.com/dijkstrasoftware/masthead-cli/archive/refs/tags/v<X.Y.Z>.tar.gz \
     | shasum -a 256
   ```
3. Update `url` and `sha256` in `Formula/masthead.rb`, commit, and push.
