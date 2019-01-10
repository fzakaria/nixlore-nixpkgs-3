From: "agentpt5" <agentpt5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Flexget 2.17.20: add transmissionrpc as dependency
Date: Thu, 10 Jan 2019 06:54:07 +0000
Message-ID: <53735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53735
X-GitHub-Login: agentpt5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
Some entries from propagatedBuildInputs were removed from the latest flexget upgrade.  One such removed dependency is transmissionrpc, which is needed for flexget to communicate with transmission client.  The one and only change of this pull request is to add back transmissionrpc to propagatedBuildInputs.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53735
base-commit: bf5f85ea2e38284ef2c23bdd211ebfb7c80a002b
