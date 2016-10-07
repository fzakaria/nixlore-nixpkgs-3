From: "cko" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] arduino: 1.6.9 -> 1.6.12 (second try)
Date: Fri, 07 Oct 2016 18:17:42 +0000
Message-ID: <19335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19335
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing
  `nix-env --option build-use-sandbox true -f . -iA arduino`
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

hopefully this one works better than the first one ;-)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19335
base-commit: 2eeab5e3b2e3f3ccd3c8fe55c367c71d2959a900
