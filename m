From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] path64: remove
Date: Sat, 16 Jul 2016 00:21:57 +0000
Message-ID: <16997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16997
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The project seem to be inactive since 2010 (http://www.path64.org/). The
repository is also unavailable now.
###### Things done
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Found at https://github.com/NixOS/nixpkgs/issues/15558.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16997
base-commit: bc685f8a7cad47d0c21ff5bbc24ab3e6aa88a0c5
