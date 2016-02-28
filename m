From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postfix: use relative symlinks for mailq and newaliases
Date: Sun, 28 Feb 2016 08:30:03 +0000
Message-ID: <13536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13536
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested via `nix.useChroot`.
- [x] Built on platform(s): x86_64-linux.
- [ ] Tested compilation of all pkgs that depend on this change.
- [x] Tested execution of binary products.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### Extra

Fixes #12017.
Replaces #12033.

cc @gebner @peti @wmertens.

(Woa templates)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13536
base-commit: 4c17d3892b34356ba00e15c4ea82cf08c1e7e809
