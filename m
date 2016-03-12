From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] azure-cli: 0.9.15 -> 0.9.17
Date: Sat, 12 Mar 2016 00:01:15 +0000
Message-ID: <13849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13849
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS) **no**
- [x] Built on platform(s): NixOS / OSX / Linux **NixOS (linux)**
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` **n/a**
- [x] Tested execution of all binary files (usually in `./result/bin/`) **yes**
- [x] Fits [CONTRIBUTING.md] **yes** (https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13849
base-commit: 2f398c365f337d48c374dacecec698d982e6592e
