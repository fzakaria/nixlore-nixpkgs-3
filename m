From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Newsbeuter: fix darwin build and podbeuter download
Date: Fri, 20 Jan 2017 01:42:59 +0000
Message-ID: <21996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21996
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I've been installing newsbeuter with homebrew, but I noticed that whenever I tried to download anything in podbeuter, it would segfault.  That got me off my butt to get the whole thing working via nix instead.

I'm willing to add myself as a maintainer.

###### Things done

- ~~[ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)~~
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- ~~[ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`~~
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21996
base-commit: f11a0e0efffe017fe6c4bee44f4e39b74a12516f
