From: "ChengCat" <ChengCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opam: fix issue and upgrade
Date: Fri, 25 Jan 2019 04:32:44 +0000
Message-ID: <54566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54566
X-GitHub-Login: ChengCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix #47544, and also upgrade to version 2.0.2.

There may be some problems with this patch. Please edit my branch if something needs to be fixed.
* `opam-mccs-darwin.patch` seems to be outdated. I don't know what it does, and I don't need to run opam on MacOS.
* Some warnings are shown when building opam, but opam seems to work fine.

@henrytill @vbgl

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54566
base-commit: cb14f1404a4d44c97f8c3003f075ae6a21cc9e63
