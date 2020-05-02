From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] enlightenment.efl: 1.23.3 -> 1.24.0; new test module
Date: Sat, 02 May 2020 03:32:44 +0000
Message-ID: <86519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86519
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- enlightenment.efl: format with nixpkgs-fmt
- enlightenment.efl: 1.23.3 -> [1.24.0](https://www.enlightenment.org/news/efl-1.24.0)
- enlightenment.efl: migrate to python3
- enlightenment.econnman: migrate to python3
- pythonPackages.pythonefl: format
- pythonPackages.python-efl: 1.23.0 -> [1.24.0](https://sourceforge.net/p/enlightenment/mailman/message/36997426/)

_Added_:
- nixos/tests: add enlightenment desktop environment

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86519
base-commit: 499b5feac9dfad6706519b123ce201defd74b2ea
