From: "cko" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] arduino: 1.6.9 -> 1.6.12
Date: Mon, 03 Oct 2016 22:10:42 +0000
Message-ID: <19211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19211
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19211
base-commit: 38dbb8008d9103c139bc0fb3f9580acb10fd2fcf
