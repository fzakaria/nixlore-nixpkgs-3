From: "adamscott" <adamscott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wla-dx-git: 2016-02-27 -> 2017-06-05
Date: Tue, 04 Jul 2017 01:11:02 +0000
Message-ID: <27107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27107
X-GitHub-Login: adamscott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Change to version 2017-06-05
- Add version attribute

###### Motivation for this change
Added version attribute as it is easier:
- to know that the package name is "wla-dx-git"
- to update the version from now on

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27107
base-commit: cb703f1314987fe22a9a5fc3b468b7f311cc1ab7
