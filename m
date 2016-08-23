From: "kevinmarsh" <kevinmarsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.django: 1.9.5 -> 1.9.9 and 1.8.12 -> 1.8.14
Date: Tue, 23 Aug 2016 12:50:51 +0000
Message-ID: <17938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17938
X-GitHub-Login: kevinmarsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Keeping up to date with latest bug fixes and security patches.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17938
base-commit: b71d71c576df3dbac8af76241260246010e08536
