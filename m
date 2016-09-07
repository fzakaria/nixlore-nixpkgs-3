From: "erikryb" <erikryb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Add x11 service for unclutter-xfixes
Date: Wed, 07 Sep 2016 17:52:42 +0000
Message-ID: <18398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18398
X-GitHub-Login: erikryb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is a service similar to the unclutter service, but for the new unclutter-xfixes. There is some [effort](https://github.com/Airblader/unclutter-xfixes/issues/14) to make unclutter-xfixes compatible with unclutter, but for now it is probably best to keep them as two different modules.
###### Things done
- [x] Tested using sandboxing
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18398
base-commit: 86ee97aee19116dbc563a029e33319fbfaec36cf
