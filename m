From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] brave: Add libpulseaudio
Date: Fri, 05 Jul 2019 09:21:58 +0000
Message-ID: <64331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64331
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes #63966

###### Things done
```
$ nix path-info -S /nix/store/h51l8lmwnmm779sp97zwrq0wciymraw2-brave-0.65.118/
/nix/store/h51l8lmwnmm779sp97zwrq0wciymraw2-brave-0.65.118        640199928

$ nix path-info -S /nix/store/n4v5f7is0fnlq205lbnpnpkp9rrlr6kk-brave-0.65.118
/nix/store/n4v5f7is0fnlq205lbnpnpkp9rrlr6kk-brave-0.65.118        646592456
```
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64331
base-commit: 51aa3cc4855c5964a6e71adcf7b79c1a0c23f322
