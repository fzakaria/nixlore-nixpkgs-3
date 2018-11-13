From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jackett: 0.10.420 -> 0.10.434
Date: Tue, 13 Nov 2018 13:15:55 +0000
Message-ID: <50306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50306
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Changelog from 0.10.420 :

- Ethor.net: make MULTI replacement configurable (Thank you @kaso17)
- ImmortalSeed: fix skipped first release (Thank you @kaso17)
- GFXPeers: add freeleech detection (Thank you @kaso17)
- Nordicbits: category mapping and template 7 related fixes (Thank you @kaso17)
- RARBG: default to all categories (Thank you @kaso17)
- move from apollo to orpheus (#4149) (Thank you @sentriz)
- Myanonamouse: use API (Thank you @kaso17)
- MyAnonamouse: fix category handling (Thank you @kaso17)
- SceneHD: add indexer (Thank you @kaso17)
- Anthelion: renamed from TehConnection.me (Thank you @kaso17)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50306
base-commit: 245f25586b590fe013c7fb579c228c382b806e0b
