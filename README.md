# MITRE Aviation Homebrew Tap

[Homebrew](https://brew.sh) formulae for MITRE's open-source aviation tools.

| Formula | Description |
| --- | --- |
| [`boogie`](Formula/boogie.rb) | [boogie-cli](https://github.com/mitre-public/boogie-cli): a command-line viewer for ARINC 424 (text and XML) and DAFIF navigation data, built on [Boogie](https://github.com/mitre-public/boogie) |

## Install

```shell
brew install mitre-public/aviation/boogie
```

Or tap once and install by name:

```shell
brew tap mitre-public/aviation
brew install boogie
```

In a `Brewfile`:

```ruby
tap "mitre-public/aviation"
brew "boogie"
```

`boogie` runs on Homebrew's `openjdk`, which is installed with it. Set `JAVA_HOME` to use another Java 17 or later.

## Updating formulae

A daily workflow (`brew bump`) checks each formula's project for a new GitHub release and opens a pull request that
updates its URL and checksum. Pull requests are tested by `brew test-bot` on macOS and Linux, which installs the
formula and runs its `test` block. To update a formula by hand:

```shell
brew bump-formula-pr --url=https://github.com/mitre-public/boogie-cli/releases/download/VERSION/boogie-VERSION.tar.gz mitre-public/aviation/boogie
```

## License

The formulae in this repository are licensed under the [Apache License 2.0](LICENSE). Each tool has its own license.
