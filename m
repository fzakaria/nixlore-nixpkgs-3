From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Python: package updates and fixes
Date: Sat, 20 Jan 2018 11:04:39 +0000
Message-ID: <34077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34077
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR also includes commits from:
- https://github.com/NixOS/nixpkgs/pull/33615
- https://github.com/NixOS/nixpkgs/pull/33983
- https://github.com/NixOS/nixpkgs/pull/33916
- https://github.com/NixOS/nixpkgs/pull/33977
- https://github.com/NixOS/nixpkgs/pull/33758

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Hydra job at https://hydra.nixos.org/jobset/nixpkgs/python-unstable. First evaluation is 1427848.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34077
base-commit: 94f4857bc507b59d930dba72a9c643878ae854d2
