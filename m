From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] cataclysm-dda{,-git}: miscellaneous updates
Date: Thu, 08 Feb 2018 08:36:44 +0000
Message-ID: <34729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34729
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Basically maintenances of cataclysm-dda{,-git} packages.

###### Things done

- Maintenance things
    - Update homepage
    - Clean up old codes
    - Fix the stable version's dependency to ncurses5
    - Change the git version's version display in the title, as it was still 0.C

- Minor enhancements
    - Add Linux desktop launcher
    - Add option to install the console version (no tiles): e.g., `cataclysm-dda.override { tiles = false; }`

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34729
base-commit: 1307ffdcd28d3c0d2a38e734dd3c7e267b44dc6a
