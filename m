From: "Xitonight" <Xitonight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sesh: 2.34.0 -> 2.38.0
Date: Wed, 09 Dec 2026 23:23:23 +0000
Message-ID: <600090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600090
X-GitHub-Login: Xitonight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209232323.rczNiV4wsHRYL2tZ-fO_Me0mnFc5XZ3ELO9hTeY-vJo@z>

Bump `sesh` from 2.34.0 to 2.38.0 and add myself (`xitonight`) to `meta.maintainers`.

- Changelogs:
  - [v2.38.0](https://github.com/joshmedeski/sesh/releases/tag/v2.38.0)
  - [v2.37.0](https://github.com/joshmedeski/sesh/releases/tag/v2.37.0)
  - [v2.36.0](https://github.com/joshmedeski/sesh/releases/tag/v2.36.0)
  - [v2.35.0](https://github.com/joshmedeski/sesh/releases/tag/v2.35.0)
- Diff: https://github.com/joshmedeski/sesh/compare/v2.34.0...v2.38.0

### Key changes between 2.34.0 and 2.38.0:
- **v2.38.0**:
  - Cached multiplexer sessions
  - Ctrl+X prompts name your multiplexer
- **v2.37.0**:
  - Custom session sources via `[[source]]` blocks in `sesh.toml`
  - Update notices in picker/version (automatically disabled on Nix installations)
  - `tmuxinator` converted into a built-in source
  - Validation for `default_sources` and config error improvements
  - Fix for quoted links in `sesh url`
- **v2.36.0**:
  - `--kill-current` (`-k`) to kill and replace session on switch
  - `sesh kill <name>` to kill active multiplexer sessions
  - Multi-host and window support for Rex
  - Quick number jumps (`1`-`9`) and bare domain detection in `sesh url`
  - Preserved dots in tmux 3.7+ session names
- **v2.35.0**:
  - Multiplexer abstraction with support for Herdr and Rex backends alongside tmux
  - `sesh url` command to open links found in the current pane
  - Jujutsu (`.jj`) workspace support
  - Worktree enhancements (GitLab/forge support, clipboard connection, run commands in new window)
  - `--background` creation flag for headless/scripted usage

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600090
base-commit: b110632d8bb77c51adb0b78d317ce5c23e9a991a
