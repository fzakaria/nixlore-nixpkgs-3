From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] scanbd: add missing jpeg dependency
Date: Fri, 17 Jun 2016 22:00:25 +0000
Message-ID: <16304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16304
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I tried to install `scanbd`, but it failed due to a missing dependency.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

_I'd like to prevent other missing dependencies, but I'm not completely sure how to test this in isolation; the link in the pull request template ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox)) does not work properly._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16304
base-commit: ed46b468b09dd0a44450b7df348e6a572a424529
