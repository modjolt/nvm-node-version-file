# nvm: use the version in .node-version

<!-- modjolt:generated start -->
<img src="images/modjolt-mark.png" alt="ModJolt" width="160">

**Official [ModJolt](https://github.com/modjolt/modjolt) mod.** ModJolt: you describe the feature you want in an app, Claude Code builds it, and ModJolt keeps it working when the app updates. Not endorsed by the nvm project.

![Terminal: with 20 in .node-version, nvm use switches to Node v20.20.2; once .nvmrc says 22 it wins; lts/* in .node-version is refused with a clear message](images/demo.png)

In [nvm](https://github.com/nvm-sh/nvm) **v0.42.0**, a project with no `.nvmrc` gets its Node.js version from `.node-version`, the file several other version managers read. `.nvmrc` always wins, so projects that have one work exactly as before. People have asked for it in [nvm#794](https://github.com/nvm-sh/nvm/issues/794) since 2015.

**Asked for in** [nvm #794](https://github.com/nvm-sh/nvm/issues/794).

## Install

**Runs on macOS.** Not tried on Linux yet.

**1.** Once, in Claude Code:

```text
/plugin install modjolt --marketplace modjolt/modjolt
```

**2.** Paste:

```text
Give me nvm-sh/nvm with this exact mod: https://github.com/modjolt/nvm-node-version-file/tree/52b338374738feb979712830581d9ce530a23afe/node-version-file and nothing else. Use ModJolt from its Claude Code plugin; if ModJolt is not installed, stop and ask me to run /plugin install modjolt --marketplace modjolt/modjolt first. Use a fresh copy of the nvm version the mod names. Before the import, run modjolt config install "" in that copy: nvm has nothing to install, and ModJolt 0.4.0-rc.6 would otherwise stop at npm install. Show me what the mod changes and stop for my own approval before any third-party code runs. Then open the working app.
```

Nothing from the mod runs until you approve it in your own terminal. The link is pinned to commit `52b338374738feb979712830581d9ce530a23afe`.

## What it does and does not do

`nvm use`, `install`, `run`, `exec` and `which`, called without a version, look for `.nvmrc` in this folder and the ones above it, as before. Only if there is none do they look for `.node-version` the same way. The file must hold one version number: `22`, `22.11` or `22.11.0`, with or without a leading `v`. Anything else (aliases such as `lts/*`, ranges, comments, several lines) is refused with a message that does not print the file's contents. `nvm use --save` still writes `.nvmrc`.

nvm's maintainer has held back on this because `.node-version` has no agreed format across tools. That is a fair concern, and it is why this mod accepts plain version numbers only. It is an independent mod for people who want it today, not a statement about what nvm should do. An upstream pull request is open: [nvm#3351](https://github.com/nvm-sh/nvm/pull/3351).

Checked in bash, zsh and dash on macOS: 130 assertions, and 188 runs without a `.node-version` file that give the same output as stock nvm. nvm's own fast tests, run in ModJolt's sandbox, gave the same result with and without the mod: 284 passed and the same 164 failed both times, many of them because the sandbox blocks the temporary folders they need. Those 164 therefore say nothing about this mod.

**Create.** Ask Claude to extend this mod and keep these checks. That stays on your machine until you share it.

**Share.** A mod you publish is a community mod under your name. It is not an official ModJolt mod.

## Checks and the tested code

| | Application runtime | Check record |
|---|---|---|
| macOS | Native. | 2026-12-16, on a Mac, with ModJolt 0.4.0-rc.6. Code: nvm v0.42.0, mod tree `52b338374738feb979712830581d9ce530a23afe`. Evidence: `node-version-file/images/demo.png` in that tree. Checks: `version-file-picked` and `stock-unchanged`. |
| Linux | The app can run on Linux. | Not recorded. |

No Node.js requirement. No install or build step: nvm is plain shell.

## Licence

Independent mod, not endorsed by the nvm project; the code change follows nvm's MIT licence ([UPSTREAM-LICENSE](node-version-file/UPSTREAM-LICENSE)); this repository's own files (checks, docs) are MIT ([LICENSE](LICENSE)).

Made with [ModJolt](https://github.com/modjolt/modjolt). Make the feature. Keep the change. Share the feature, not the fork.
<!-- modjolt:generated end -->
