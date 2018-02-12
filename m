From: "gwils" <gwils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hackage: update all-cabal-hashes snapshot
Date: Mon, 12 Feb 2018 04:09:45 +0000
Message-ID: <34871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34871
X-GitHub-Login: gwils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(This is a `git cherry-pick -xe` of #34870)

(cherry picked from commit 85701a15ae86f627e1fa07cff5fd9e8af31d68a5)
Reason: I want to be able to use newer packages with callHackage

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34871
base-commit: 395fe7f8bcbb6949147e6c6acd3333ee09adeca4
