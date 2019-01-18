From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Keybase 2.13.1
Date: Fri, 18 Jan 2019 16:31:03 +0000
Message-ID: <54277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54277
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This change updates the keybase clients to version 2.13.1

This update introduces a Stellar (XLM) wallet built-in to the GUI client.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
~- [] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - /nix/store/crmrla0ldzwq9xxi7sk95mpyq20n3xc2-keybase-gui-2.13.0    514194056
  - /nix/store/agy45qxjhd1599rvw04j0lf068y9cbqw-keybase-gui-2.13.1    602877480
  - /nix/store/7f052pbid2v2sr0wkpi1x8fpjxyiavmk-keybase-2.11.0-bin     83144176
  - /nix/store/95kli1cw668417w6ff4mck35jgr6dx23-keybase-2.13.1-bin     84715536

~- [ ] Assured whether relevant documentation is up to date~
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54277
base-commit: 6d022fb6cc60298834bdfc97f67d96b6c2fd5b26
