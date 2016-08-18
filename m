From: "silvio" <silvio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tig: 2.1.1 -> 2.2
Date: Thu, 18 Aug 2016 14:27:14 +0000
Message-ID: <17824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17824
X-GitHub-Login: silvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

package update
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Signed-off-by: Silvio Fricke silvio.fricke@gmail.com

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17824
base-commit: c409710b200059a4713d6c3c5a44bd9749f837ab
