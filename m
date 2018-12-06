From: "nlvw" <nlvw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bitwarden-cli: init at 1.6.0
Date: Thu, 06 Dec 2018 21:05:26 +0000
Message-ID: <51637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51637
X-GitHub-Login: nlvw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Make the bitwarden cli client available to nix/nixos. https://github.com/NixOS/nixpkgs/issues/51212

###### Things done
- added "pkgs/tools/security/bitwarden-cli/default.nix"
- updated all-packages.nix to include bitwarden-cli
- added myself to the maintainer list as "wolfereign"

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51637
base-commit: 577d73e486e5899132ff24b2c248e8ec56a26aec
