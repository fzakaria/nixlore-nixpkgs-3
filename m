From: "1stvamp" <1stvamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] knixl: init at 1.13.0
Date: Tue, 24 Nov 2026 17:51:11 +0000
Message-ID: <592656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592656
X-GitHub-Login: 1stvamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124175111.IBiWL0orAN_XE4gCFtnQ1sSYgaXLbgZf60WP_2dNVxg@z>

Adds knixl, and adds me into the maintainer list.

knixl is a CLI and TUI for defining your hosts in KDL and generating readable **reproducible** Nix that is checked, verified, sha/version pinned and testable on CI.

I use it myself to maintain my homelab machines and Framework laptop. :) 

**Note about nixfmt wrapper**: nixfmt goes onto PATH with `--suffix`, so a project's own nixfmt wins. This is because the nixfmt version is also pinned in the lockfile.

`aarch64` and `darwin` were built on GitHub Actions with [nixpkgs-review-gha](https://github.com/Defelo/nixpkgs-review-gha).

Homepage: https://knixl.dev/

## Things done


- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/592656
base-commit: 6ca3e53ddf2deee6c8d8b2b1bf03b7b16b184245
