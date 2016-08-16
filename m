From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] calibre: 2.58.0 -> 2.64.0
Date: Tue, 16 Aug 2016 07:11:00 +0000
Message-ID: <17771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17771
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upgrading calibre to the latest release.
###### Things done
- [x] Tested using sandboxing (nix.useSandbox)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Extension definitions were moved to extensions.json, so the patch needed to be updated.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17771
base-commit: 24ab0460a9cf63a91aa3681e6f6557c05b48bf33
