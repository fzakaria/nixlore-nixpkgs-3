From: "nathantalewis" <nathantalewis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spideroak: 7.1.0 -> 7.5.0
Date: Wed, 27 Mar 2019 17:54:01 +0000
Message-ID: <58450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58450
X-GitHub-Login: nathantalewis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
A few new versions of SpiderOak have been released.

This is a follow up to https://github.com/NixOS/nixpkgs/pull/55010, but even more versions have been released since then so I'm making this new PR and leaving the old one closed.

###### Things done
This bumps the version and removes 32 bit support, since it is no longer supported upstream for Linux.

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58450
base-commit: 8137fa520b33f2f7fd87ec9327d22cabf87f93cf
