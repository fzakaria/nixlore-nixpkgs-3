From: "fmnxl" <fmnxl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] androidenv: add emulator v29.3.6
Date: Mon, 27 Jan 2020 18:53:48 +0000
Message-ID: <78623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78623
X-GitHub-Login: fmnxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Android SDK packages are getting out of date. The bash script to automatically generate the packages derivation seems to be broken, and I will attempt to fix it in the near future.

###### Things done

- Adds an updated version of the android emulator (v29.3.6)

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] ~Ensured that relevant documentation is up to date~ N/A
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78623
base-commit: a58404485592b22983e080c711136c8c20a1e37b
