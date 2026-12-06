# homebrew-tap

Homebrew tap for small macOS shell utilities by masaki39.

```sh
brew install masaki39/tap/<tool>
```

You do not need `brew tap masaki39/tap` first: `brew install` adds the tap automatically.

## Tools

| Tool | What it does | Install |
|---|---|---|
| [ghq-fzf](https://github.com/masaki39/ghq-fzf) | Interactive ghq repository picker with fzf | `brew install masaki39/tap/ghq-fzf` |
| [typewriter](bin/typewriter) | Types text char by char, or shows fortune messages | `brew install masaki39/tap/typewriter` |
| [csl](bin/csl) | Zotero CSL style picker, copies to the clipboard | `brew install masaki39/tap/csl` |
| [emoji](bin/emoji) | Emoji picker, copies to the clipboard | `brew install masaki39/tap/emoji` |
| [html2png](https://github.com/masaki39/quicklook.yazi) | Renders a local HTML file to PNG with WebKit | `brew install masaki39/tap/html2png` |
| [kenv](https://github.com/masaki39/kenv) | Keeps API keys in an auto-locking macOS keychain and passes them per command | `brew install masaki39/tap/kenv` |
| [mirr](https://github.com/masaki39/mirr) | Mirrors a directory to an exFAT drive with rsync, keeping deleted files in a dated trash | `brew install masaki39/tap/mirr` |

ghq-fzf and kenv need a one-time setup after installing (`ghq-fzf install`, `kenv init`).

## Usage

<details>
<summary><b>ghq-fzf</b></summary>

Interactive repository picker powered by ghq + fzf. Works out of the box, no configuration required. See the [documentation](https://github.com/masaki39/ghq-fzf).

```sh
brew install masaki39/tap/ghq-fzf
ghq-fzf install
```

</details>

<details>
<summary><b>typewriter</b></summary>

Displays text with a typewriter effect.

```sh
typewriter "Hello, World!"   # type message char by char (press any key to skip)
typewriter                   # continuous fortune mode
typewriter --help
```

</details>

<details>
<summary><b>csl</b></summary>

Interactive Zotero CSL style selector with clipboard integration.

```sh
csl --help
```

</details>

<details>
<summary><b>emoji</b></summary>

Interactive emoji picker with clipboard integration.

```sh
emoji           # open interactive picker
emoji face      # open picker with pre-filled search
emoji --help
```

</details>

<details>
<summary><b>html2png</b></summary>

Renders a local HTML file to PNG with WebKit. Helper for [quicklook.yazi](https://github.com/masaki39/quicklook.yazi), which uses it to preview legacy Office files (`.xls` / `.doc` / `.ppt`).

```sh
html2png in.html out.png 1920
```

</details>

<details>
<summary><b>kenv</b></summary>

Keeps API keys in a dedicated, auto-locking macOS keychain and passes them to one command at a time as environment variables. See the [documentation](https://github.com/masaki39/kenv).

```sh
kenv init                                   # once per machine
kenv set OPENAI_API_KEY                     # hidden prompt
kenv run OPENAI_API_KEY -- python main.py   # only this process sees the key
```

</details>

<details>
<summary><b>mirr</b></summary>

Mirrors a directory to an external drive with `rsync --delete`. Deleted or overwritten files go to a dated trash folder, and exFAT quirks (NFD names, `._*` sidecars) are handled. See the [documentation](https://github.com/masaki39/mirr).

```sh
mirr -n ~/notes "/Volumes/Drive/backup"   # dry run
mirr ~/notes "/Volumes/Drive/backup"      # mirror to /Volumes/Drive/backup/notes
```

</details>

## Archived

| Tool | Status |
|---|---|
| ~~[airdrop-cli](https://github.com/masaki39/airdrop-cli)~~ | Deprecated. The fork is archived and no longer maintained. `brew install` still works but shows a warning. |

## For Developers

<details>
<summary><b>Releasing a new version</b></summary>

Each tool is versioned independently using per-tool tags (e.g. `ghq-fzf-v1.0.0`).

1. Update `Formula/<tool>.rb` with the new version in the `url` field
2. Commit and push to `main`
3. Create and push the tag:
   ```sh
   git tag <tool>-v<version>
   git push origin <tool>-v<version>
   ```
4. Get the sha256 from the tarball:
   ```sh
   curl -sL https://github.com/masaki39/homebrew-tap/archive/refs/tags/<tool>-v<version>.tar.gz | shasum -a 256
   ```
5. Update `sha256` in the formula and push to `main`

</details>
