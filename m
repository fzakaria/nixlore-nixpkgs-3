From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dropbox: 3.20.1 -> 4.4.29
Date: Sun, 12 Jun 2016 20:18:23 +0000
Message-ID: <16195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16195
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

maintenance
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
## Porting to stable
- [ ] Before backporting this to stable, consider whether to also backport the recent shift towards bundled libraries

cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16195
base-commit: 852e9c309638c3e1c0e611c70a2b443d52455aca
