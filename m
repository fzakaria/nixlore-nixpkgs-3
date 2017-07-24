From: "konimex" <konimex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] neofetch: 3.0.1 -> 3.2.0
Date: Mon, 24 Jul 2017 10:38:52 +0000
Message-ID: <27608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27608
X-GitHub-Login: konimex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The patch is needed to address https://github.com/dylanaraps/neofetch/issues/752. The patches are in upstream, but not in 3.2.0. The patch won't be needed in any subsequent releases.

###### Things done

Please check what applies. Note that these are not hard requirements but mereley serve as information for reviewers.

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc: @alibabzo

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27608
base-commit: 11e13306f7084c0b60a62dc5dd6a3cff92d41e79
