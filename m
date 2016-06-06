From: "choochootrain" <choochootrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xbanish service: init at 1.4
Date: Mon, 06 Jun 2016 13:10:54 +0000
Message-ID: <16023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16023
X-GitHub-Login: choochootrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add service to enable xbanish for tiling window managers and the overly picky
###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Tested this locally and everything is happy. The guidelines don't mention any additional testing for `nixos` modules but I'm happy to oblige if anyone has suggestions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16023
base-commit: 1048d3ddd3fdd8e34643d6b58c95409e9e72fc46
