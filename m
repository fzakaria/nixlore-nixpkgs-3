From: "hkjn" <hkjn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Add ledger_agent, trezor_agent and keepkey_agent packages
Date: Fri, 20 Sep 2019 12:25:23 +0000
Message-ID: <69153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69153
X-GitHub-Login: hkjn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add new `ledger_agent`, `trezor_agent` and `keepkey_agent` packages, providing the binaries:

* `ledger-agent`
* `ledger-gpg`
* `trezor-agent`
* `trezor-gpg`
* `keepkey-agent`

Also add hkjn as initial maintainer for `pythonPackages.trezor_agent`.

_Edit:_ Updated description after changes from review feedback.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @mmahut @np

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69153
base-commit: 85a94a2578094cd66f6e40f1ce3596bcfe90ec73
