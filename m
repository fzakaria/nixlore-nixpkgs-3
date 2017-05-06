From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] solvespace: 2.0 -> 2.3
Date: Sat, 06 May 2017 23:21:51 +0000
Message-ID: <25570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25570
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Remaining question: figure out if the version marker should include the commit hash
I'm not sure what the relevant nixpkgs conventions are, and SolveSpace doesn't have an official patch version number.
@whitequark (the maintainer) suggests including the git hash, although this doesn't provide ordering (does nix-env use version ordering?)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25570
base-commit: 1e1ef8e82d42e26f116cd39e69048477ea2ffbd7
