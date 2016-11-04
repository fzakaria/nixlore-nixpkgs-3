From: "uwap" <uwap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] quassel: Add a package option
Date: Fri, 04 Nov 2016 15:25:43 +0000
Message-ID: <20159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20159
X-GitHub-Login: uwap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
There are packages for quassel with qt4 and qt5 because quassel and KDE don't work together with qt5. For a server application this is irrelevant if you have a server that deploys a quassel daemon. A qt5 version can has advantages so it should be up to the user what package should be used.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] OS X
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20159
base-commit: cfab26a768dcadd2886cad04d39f1be014260ea1
