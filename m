From: "cko" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] redis: 3.0.7 -> 3.2.2
Date: Sat, 30 Jul 2016 20:16:41 +0000
Message-ID: <17387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17387
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing
  Used: `nix-env --option build-use-sandbox true -f . -iA redis`
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17387
base-commit: 255227780e481669c201960e77bda03ae392de1b
