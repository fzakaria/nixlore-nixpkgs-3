From: "scubed2" <scubed2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fceux: 2.2.3 -> 2020-01-29
Date: Fri, 31 Jan 2020 05:57:47 +0000
Message-ID: <78943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78943
X-GitHub-Login: scubed2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Version bump for Python 3 compatibility within scons build rule for
https://github.com/NixOS/nixpkgs/pull/75877

I've manually, locally built with both Python 2 and Python 3 (using above pull request patched in).

I'm using a github snapshot instead of a release because there haven't been any formal releases since 2.2.3 in 2016, but there have been github updates.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78943
base-commit: 27c3d36741b6d5830c35aabb8c0044b164330eff
