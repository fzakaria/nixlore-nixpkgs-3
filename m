From: "tavyc" <tavyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hhvm: 3.6.0 -> 3.12.1
Date: Wed, 23 Mar 2016 11:57:23 +0000
Message-ID: <14151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14151
X-GitHub-Login: tavyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

HHVM 3.6 support ended 1 March 2016, update to 3.12

Compile-tested on master (7fe888e) and release-16.03 (d664e30)

Fixes issue #13898 

cc @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14151
base-commit: 4393e65a4470b20d320262060d2141e9e1bc58a3
