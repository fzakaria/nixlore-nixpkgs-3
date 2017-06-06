From: "uskudnik" <uskudnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] idea.idea-ultimate: 2017.1.2 -> 2017.1.3
Date: Tue, 06 Jun 2017 14:55:10 +0000
Message-ID: <26425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26425
X-GitHub-Login: uskudnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Jetbrains released a new minor version.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Note: First pull request on NixOS/nixpkgs, if I missed something please let me know. I tested the package by `nix-build -A idea.idea-ultimate`, tested `./result/bin/idea-ultimate` and later installed it into my profile with `nix-env -f . -iA idea.idea-ultimate`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26425
base-commit: 66963789118f131deae8554a9b3e7ab527654e9d
