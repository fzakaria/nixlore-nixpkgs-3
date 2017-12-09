From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [WIP] initial code drop for Gurobi solver
Date: Sat, 09 Dec 2017 14:31:19 +0000
Message-ID: <32513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32513
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

We use the Gurobi solver for some of our work; it is easy to obtain an academic license, and is typically far superior to open source solvers.

Once logged in, you can [download for various platforms](http://www.gurobi.com/downloads/gurobi-optimizer) including Mac OS X. I do not have OS X nor do I know enough nix to know how to generify the nix expression for OS X.

###### Things done

I'll try to follow contributing.md more closely once issues are resolved re: OS X and any others that come up, as well as updating Gurobi to the latest version.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32513
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
