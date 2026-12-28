From: "rawquartz" <rawquartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] svt-av1: add rawquartz as maintainer
Date: Mon, 28 Dec 2026 15:20:22 +0000
Message-ID: <608535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608535
X-GitHub-Login: rawquartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228152022.Uivs_vju6G3Ob2sr9-DYXSHm1qWejO8K00qdFMx_mLY@z>

Adds myself to [`maintainers/maintainer-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix) and as a maintainer of `svt-av1` (on `meta.maintainers`).

`svt-av1` currently **does not** have any maintainers, and the previous version was stuck for a long time (stuck on `4.1.0`). My merged PR (https://github.com/NixOS/nixpkgs/pull/590616) updated this package to the newest version (`4.3.1`), migrating to upstream's canonical repo and ignoring non stable versions of the program, which previously had the bot trying to update to older non stable versions over the latest regular ones.

I would like to maintain `svt-av1` because i personally use this package a lot, and I wish to be able to help more directly by testing and updating this package.

Commit https://github.com/NixOS/nixpkgs/pull/608535/commits/f786f958654e3d61eb436b5b1465beaf153b86ac tested/verified with: `nix-build lib/tests/maintainers.nix`

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/608535
base-commit: 60c7000be43b5a44569b60beb959b290796df5af
