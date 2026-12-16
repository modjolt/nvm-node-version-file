<!-- modjolt:generated start -->

# nvm-sh/nvm: nvm use, install, run, exec and which pick the version from a .node-version…

**Amit Spitzer**

A community mod. Not reviewed by ModJolt. Not endorsed by nvm.

nvm use, install, run, exec and which pick the version from a .node-version file when there is no .nvmrc (nvm-sh/nvm#794 'Honor .node-version file')

Terminal transcript: the checks of node-version-file passing (mod content `0d17dcc88bb2`, 2026-12-16):

```text
$ modjolt check node-version-file
  ✓ version-file-picked  16s
  ✓ stock-unchanged  41s
✓ 2 green, 0 not  (ModJolt 0.4.0-rc.6, darwin-arm64, 2026-12-16)

--- version-file-picked: bash "$MODJOLT_CHECKS/proof.sh"
130 of 130 passed in: bash zsh dash

--- stock-unchanged: bash "$MODJOLT_CHECKS/guard.sh"
188 runs identical to stock
```

## Use

**1.** Once, in Claude Code:

```text
/plugin install modjolt --marketplace modjolt/modjolt
```

**2.** There is no link to paste. The request appears when the mod is published. Until then this copy is the mod.

To run it yourself: approve it in your own terminal, then `modjolt use`.

Nothing from the mod runs until you approve it in your own terminal. ModJolt is tested with Node.js 20, 22 and 24.

## Share

Nothing is sent until you approve a publish plan in your own terminal. The repository would be under your GitHub account. The description would not call it an official ModJolt mod.

## Where it runs, and what was checked

| | Application runtime | Check record |
|---|---|---|
| macOS | Native. The checks ran the app on the host. | Code: commit `2c3c81460220` (from tag `v0.42.0`), mod content `0d17dcc88bb2`. Environment: macOS 27.3 (Apple silicon), on the host. Checks: version-file-picked passed, stock-unchanged passed. Date: 2026-12-16. ModJolt 0.4.0-rc.6. |
| Linux | Not recorded. | Not recorded. |

ModJolt has not reviewed this mod. The author's own verification is not assumed: ModJolt runs every check again on your machine when you import it. The checks ran with Node 22.22.1.

## What it does and does not do

It changes these files of nvm-sh/nvm at commit `2c3c81460220` (from tag `v0.42.0`):

- `nvm.sh`

| Check | What it shows | Command |
|---|---|---|
| `version-file-picked` | proof: failed without the mod, passed with it | `bash "$MODJOLT_CHECKS/proof.sh"` |
| `stock-unchanged` | guard: passed with and without the mod | `bash "$MODJOLT_CHECKS/guard.sh"` |

Flagged by the automatic screen (shown again before you approve):

- build or shell scripts (nvm.sh)

It does not touch your existing copies of nvm or their data: your agent fetches a fresh copy. Undo restores code, not data the app stored while the mod ran. A check proves the behaviour it tests, not that the code is safe.

**Safety.** Someone else's code. Its checks, dependency install and build then run in the operating system's sandbox and with no network (the dependency download alone reaches package registries, and runs no scripts; the dependencies' install scripts, the app's own lifecycle scripts such as `prepare`, and builds then run sandboxed without network). The app then runs with your own rights.

## Licence

- Upstream: [nvm-sh/nvm](https://github.com/nvm-sh/nvm), MIT; its licence file: [UPSTREAM-LICENSE](UPSTREAM-LICENSE) (`LICENSE.md`). The change follows the upstream licence.
- This repository's own files (checks, docs) are MIT ([LICENSE](LICENSE)), unless their creator says otherwise.
- This mod: Amit Spitzer
- Independent of the nvm-sh/nvm project. Licence notices stay if the credit below is removed.

<!-- modjolt:generated end -->

Made with [ModJolt](https://github.com/modjolt/modjolt). This line may be removed. The licence notice stays.
