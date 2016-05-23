From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnumake: add version 4.2
Date: Mon, 23 May 2016 06:30:16 +0000
Message-ID: <15637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15637
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Obviously, I just copied the package for 4.1, removing the patch that was already applied.  The complete set of dependent builds seemed a little too big to run on my machine, but I built a few of them and they seemed to do okay.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15637
base-commit: 0f384e5cf2d47ab389eb849d659fb4882887bf6c
