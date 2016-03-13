From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add hypothesis 3.1
Date: Sun, 13 Mar 2016 07:25:24 +0000
Message-ID: <13876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13876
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
###### More

Because updating hypothesis from 1.14.0 to 3.1 is not that easy (see https://github.com/NixOS/nixpkgs/pull/13835), I'm trying a different path here: rename current hypothesis to hypothesis1, change all derivations depending on hypothesis to now depend on `hypothesis1`, add hypothesis 3.1 under the name `hypothesis`.

cc @lancelotsix @domenkozar @FRidh 

---

_Please note, that points are not mandatory, but rather desired._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13876
base-commit: 7b5e5622c293875ab07bcafc8785fc01f3d84575
