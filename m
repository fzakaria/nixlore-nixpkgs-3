From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spacefm: fix segfault by exporting shared-mime-info/share in XDG_DATA_DIRS
Date: Sun, 11 Mar 2018 12:27:14 +0000
Message-ID: <36797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36797
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
Fixes #31797.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36797
base-commit: faf094adef2e3987117babbceccdfefc468b4f9f
