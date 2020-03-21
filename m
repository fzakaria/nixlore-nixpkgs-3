From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] clipboard-indicator: removed broken flag.
Date: Sat, 21 Mar 2020 17:37:03 +0000
Message-ID: <83088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83088
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This gnome3 extension still works with gnome3.34, making the broken flag unnecessary.

###### Things done
Removed the traces that made the extension broken and uninstallable via normal ways.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
cc @jonafato

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83088
base-commit: 1ff9d94f38c739b9d1e914651c1136f94749e159
