# JoeriDijkstra/homebrew-tap

Homebrew formulae for my tools.

## Install

```sh
brew install joeridijkstra/tap/masthead
```

(or, in two steps:)

```sh
brew tap joeridijkstra/tap
brew install masthead
```

## Formulae

- **masthead** — local preview and packaging for
  [Masthead](https://masthead.site) themes. Build a theme, run
  `masthead preview` to see it live, `masthead validate` to check it, and
  `masthead package` to produce an installable zip.
  Source: <https://github.com/JoeriDijkstra/masthead-cli>

  ```sh
  brew install joeridijkstra/tap/masthead          # latest release
  brew install --HEAD joeridijkstra/tap/masthead   # track main
  ```

## Releasing a new version

1. Bump `@version` in `mix.exs` and tag the release on `masthead-cli`:
   ```sh
   git tag v<X.Y.Z> && git push origin v<X.Y.Z>
   ```
2. Compute the tarball checksum:
   ```sh
   curl -sL https://github.com/JoeriDijkstra/masthead-cli/archive/refs/tags/v<X.Y.Z>.tar.gz \
     | shasum -a 256
   ```
3. Update `url` and `sha256` in `Formula/masthead.rb`, commit, and push.
