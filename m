From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] [20.03] keybase,kbfs,keybase-gui: 5.0.0 -> 5.4.2
Date: Sat, 02 May 2020 17:49:36 +0000
Message-ID: <86604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86604
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Keybase has shipped many bugfixes and an essential features (blocking other people) since this is a security focused tool backporting this version upgrades from nixpkgs/master would be desirable. 

Bufixes of features available on 5.0.0 from [upstream](https://github.com/keybase/client/releases):

5.1.0:
- Various bug fixes around team management
- Dark mode fixes
- Smaller bug fixes and performance improvements

5.1.1:
- This is a bugfix release.
- Enabled blocking users from their profile

5.2.0:
- Various bug fixes and performance improvements.

5.2.1:
- This is a bugfix release.

5.3.0:
-  Many performance improvements and bug fixes

5.3.1:
- This is a bugfix release.

5.4.0:
n/a (only feature additions and fixes of feature additions after 5.0.0)

5.4.1:
- Fix KBFS performance issues

5.4.2:
- This is a bugfix release for KBFS performance.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86604
base-commit: 9c4b22793ee2ff61615acf65f0903280c9b542f5
