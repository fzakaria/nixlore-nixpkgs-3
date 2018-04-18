From: "akru" <akru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] parity: 1.9.5 -> 1.9.7; parity-beta: 1.10.0 -> 1.10.2
Date: Wed, 18 Apr 2018 14:12:10 +0000
Message-ID: <39111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39111
X-GitHub-Login: akru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Parity ethereum client minor updates:
- https://github.com/paritytech/parity/releases/tag/v1.10.1
- https://github.com/paritytech/parity/releases/tag/v1.9.6
- https://github.com/paritytech/parity/releases/tag/v1.10.2
- https://github.com/paritytech/parity/releases/tag/v1.9.7

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39111
base-commit: 76a43d765cc9d5ed31d275abfe28b52f842f6b15
