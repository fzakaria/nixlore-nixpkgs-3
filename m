From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Upgrade the nightly rust on 15.09
Date: Mon, 22 Feb 2016 17:41:37 +0000
Message-ID: <13371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13371
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- patch prsec for updated tests
- remove the cc / linker patch
###### Things done:
- [X] Tested via `nix.useChroot`.
- [X] Built on platform(s): x86-64.
- [ ] Tested compilation of all pkgs that depend on this change.
- [X] Tested execution of binary products.
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13371
base-commit: 478d32d64a3f5ef27319b5ba8efc3fb008d5f630
