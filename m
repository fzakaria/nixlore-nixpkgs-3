From: "Xitonight" <Xitonight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sesh: 2.34.0 -> 2.36.0
Date: Wed, 09 Dec 2026 23:23:23 +0000
Message-ID: <600090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600090
X-GitHub-Login: Xitonight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209232323.T-kCo-q0enbRMT_1wqoXPccjClk60RCRLGIv8k4pyiA@z>

Bump `sesh` from 2.34.0 to 2.36.0 and add myself (`xitonight`) to `meta.maintainers`.

- Changelog: https://github.com/joshmedeski/sesh/releases/tag/v2.36.0
- Diff: https://github.com/joshmedeski/sesh/compare/v2.34.0...v2.36.0

Key highlights between 2.34.0 and 2.36.0:
- Support for Herdr and Rex multiplexers alongside tmux
- New `sesh url` command to open links in the current pane
- Jujutsu (`.jj`) workspace support
- New `--kill-current` (`-k`) and `sesh kill <name>` options
- Various fixes and picker improvements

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

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600090
base-commit: 309b2df116a8079b5b77024e1e31d624eec86da3
