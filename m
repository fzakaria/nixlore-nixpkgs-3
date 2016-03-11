From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] hypothesis: 1.14.0 -> 3.1.0
Date: Fri, 11 Mar 2016 12:07:16 +0000
Message-ID: <13835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13835
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

nox-review is still not finished, I fixed everything that got reported until now.

Question: should I continue to fix every problem found by nox-review in the process of updating hypothesis, or should I better create an hypothesis3 derivation? I'm ok with both.

/cc @domenkozar @vcunat @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13835
base-commit: c386927d8bfa9ffcfe0016e133108751bfbb33ce
