From: "dfjay" <dfjay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aerospace: 0.21.3-Beta -> 0.23.0-Beta
Date: Sun, 13 Dec 2026 11:28:19 +0000
Message-ID: <601806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601806
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213112819.rVDSpN3B-zk8XDHZKfD8y66HLJ-BWQcfSKea1YICgpE@z>

Changelog: 
https://github.com/nikitabobko/AeroSpace/releases/tag/v0.22.0-Beta
https://github.com/nikitabobko/AeroSpace/releases/tag/v0.22.1-Beta
https://github.com/nikitabobko/AeroSpace/releases/tag/v0.22.2-Beta
https://github.com/nikitabobko/AeroSpace/releases/tag/v0.23.0-Beta

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601806
base-commit: 63a419783d5c5c899846b90c9dcdb1e2825cf652
