From: "rake5k" <rake5k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] linuxPackages.hid-fanatecff: 0.2.3 -> 0.3.2
Date: Fri, 04 Dec 2026 23:23:58 +0000
Message-ID: <597714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597714
X-GitHub-Login: rake5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204232358.lC-FdUC47n7WmZ0GoLFMhkIBsNZOhIyNsKWKDMaEwfg@z>

This replaces the automatic update by [nixpkgs-update](https://github.com/NixOS/nixpkgs-update) in #596839, since the driver contains breaking changes and needs some more work, as described in the release note: https://github.com/gotzl/hid-fanatecff/releases/tag/0.3.0.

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
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [x] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597714
base-commit: bfa16c535bd93bec20d41c97927ef1eac8790a43
