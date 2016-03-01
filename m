From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libclc: 2015-03-27 -> 0.2.0
Date: Tue, 01 Mar 2016 20:58:41 +0000
Message-ID: <13604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13604
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

cc @wkennington 

Disclaimer: I have no clue about libclc, I just picked the next stable release with almost only contains the llvm bugfix. If this looks good please cherry-pick into `release-16.03` as well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13604
base-commit: d2e15a02d71ec8746d134d2fe5d552d3fb969e6b
