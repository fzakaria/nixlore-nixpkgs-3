From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] broot: 0.10.2 -> 0.11.8
Date: Fri, 10 Jan 2020 03:08:46 +0000
Message-ID: <77415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77415
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[Changes from 0.10.2 -> 0.11.8](https://github.com/Canop/broot/compare/v0.10.2...v0.11.8)
- Add shell completions made available via https://github.com/Canop/broot/commit/16a9cba1910b6d1615e80d70fcad1c0c5cef8be6
- [v0.11.7](https://github.com/Canop/broot/releases/tag/v0.11.7) also fixes a dangerous [bug](https://github.com/Canop/broot/issues/104).
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @magnetophon

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77415
base-commit: d04c6e0c26d90fe1ee3ca34d10e8d05bba897bee
