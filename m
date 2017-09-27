From: "peterbb" <peterbb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] urweb: support darwin, depend on gcc, fix paths.
Date: Wed, 27 Sep 2017 15:33:37 +0000
Message-ID: <29857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29857
X-GitHub-Login: peterbb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
1. Add support for the darwing platform.
2. Make the urweb-compiler usable without manually installing dependencies and fiddling with arguments.

###### Things done
Tested on macOS Sierra (v 10.12) and NixOS 18.03pre116475.d757d8142e (Impala).

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [X] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29857
base-commit: e253ae7d3a4ab992d2432c87514e3333a3cf744d
