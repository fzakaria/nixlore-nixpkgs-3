From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] configuration-hackage2nix.yaml: language-puppet
Date: Fri, 16 Sep 2016 20:10:56 +0000
Message-ID: <18675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18675
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`language-puppet` has been disabled by 68f43cf9a9c7189a938fbff7f4debf811c28c891

But it has been building without error on hydra for `x86_64-linux`:
https://hydra.nixos.org/job/nixos/release-16.09/nixpkgs.haskellPackages.language-puppet.x86_64-linux
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

enable for x86_64-linux only

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18675
base-commit: 2d2c311304a674d1eb8fbe6c53f719d9ae51e76e
