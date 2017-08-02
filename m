From: "mpcsh" <mpcsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] material-icons-ttf: init at 3.0.1
Date: Wed, 02 Aug 2017 06:51:48 +0000
Message-ID: <27863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27863
X-GitHub-Login: mpcsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
There was no package for this icon set, and now there is!

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] ~~Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~~ N/A
- [ ] ~~Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`~~ N/A
- [x] ~~Tested execution of all binary files (usually in `./result/bin/`)~~ N/A - but did test that the `.ttf` files end up in the same place as other icon packs (e.g. Font Awesome) and show up after an `fc-cache`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27863
base-commit: 87b215d5f72cd51ea2b649e452c107c9e14f4abf
