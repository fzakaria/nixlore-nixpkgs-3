From: "l4l4l4l4" <l4l4l4l4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] open-bamboo-networking: init at 2.4.1; orca-slicer: add withOpenBambooNetworking option
Date: Wed, 30 Dec 2026 15:27:41 +0000
Message-ID: <609474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609474
X-GitHub-Login: l4l4l4l4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230152741.uk9tePGOea_Mq7qGTIeL-OuCK6b9dfsADbI1bRi-KbU@z>

This PR adds [`open-bamboo-networking`](https://github.com/ClusterM/open-bamboo-networking) `2.4.1` - an open-source drop-in replacement for Bambu Studio / OrcaSlicer's proprietary `bambu_networking` plugin + wiring into `orca-slicer` behind an opt-in `withOpenBambooNetworking ? false` option.

## Things done

- maintainers: add l4l4l4l4
- open-bamboo-networking: init at 2.4.1 (update of stale draft #539750)
- orca-slicer: add withOpenBambooNetworking option (patches plugin lookup to honor `ORCA_NETWORK_PLUGIN_DIR` and sets it via `--set-default` when enabled)

All commits are atomic, so please welcome these changes in a single PR for simplicity's sake.

AI assistance was used, but all changes were reviewed and tested locally. All upstream unit tests passed.

## Checkboxes

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/609474
base-commit: 2dd946c25221c6c3c5eb581367efc9ae7f735570
