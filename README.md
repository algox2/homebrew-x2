# AlgoX2 Homebrew tap

Homebrew formulae for [AlgoX2](https://algox2.com), the streaming data platform.
Each formula installs a release of the [X2 SDK](https://github.com/algox2/x2sdk)
for macOS on Apple silicon.

| Formula     | Installs                                                        |
| ----------- | --------------------------------------------------------------- |
| `x2-server` | the X2 server binaries, the rows they read and example tenants |

## Install

```bash
brew tap algox2/x2
brew trust algox2/x2
brew install x2-server
```

Homebrew loads a formula of a third-party tap only after `brew trust` names the
tap.

Upgrade to a new release with `brew update && brew upgrade x2-server`.

## Run

X2 processes share memory through an 8 GiB RAM disk at `/Volumes/shm`.  Mount
it once after each boot:

```bash
disk=$(hdiutil attach -nomount ram://16777216 | awk '{print $1}')
diskutil erasevolume HFS+ shm $disk
chmod 1777 /Volumes/shm
```

The X2 tools run from the root of the release: they read `data`, start
`bin/<tool>` and write `temp/`, all in the current directory.  Make a directory
of your own that links the release's parts, and start a local instance there:

```bash
mkdir -p ~/x2 && cd ~/x2
for d in bin lib test x2 x2sdk; do ln -sfn "$(brew --prefix x2-server)/libexec/$d" $d; done
ln -sfn x2/data data
x2sup -temp
```

`brew info x2-server` prints these steps for the installed version.  The [X2 SDK](https://github.com/algox2/x2sdk) documents the tools.

## License

The formulae in this repository are licensed under the Apache License 2.0
([LICENSE](LICENSE)).  The X2 binaries they install are licensed under the
PolyForm Noncommercial License 1.0.0, in `LICENSE-server.md` of each installed
formula.  Commercial use needs a commercial license from AlgoX2:
[algox2.com/contact](https://algox2.com/contact).
