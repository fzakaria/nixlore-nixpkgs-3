From: "RostakaGmfun" <RostakaGmfun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] saleae-logic: 1.2.10 -> 1.2.28
Date: Sat, 12 Jan 2019 13:48:25 +0000
Message-ID: <53844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53844
X-GitHub-Login: RostakaGmfun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The older 1.2.10 version does not support new Saleae devices well, like Saleae Logic Pro 16.

###### Things done

i686 platform was removed because Saleae stopped providing 32-bit
builds since 1.2.11.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53844
base-commit: dba7af031d9052e70dcb864cb423f0ca4fba47c5
