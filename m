From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bspwm: 0.9 -> 0.9.1 (16.03 channel)
Date: Sun, 01 May 2016 20:56:00 +0000
Message-ID: <15145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15145
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug described in [this issue](https://github.com/baskerville/bspwm/issues/285) in which bspwm cannot create a socket (and therefore cannot start!) is pretty serious. Upgrading to 0.9.1 fixes it.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is more than just a bugfix release. Make sure to read
https://github.com/baskerville/bspwm/wiki/Upcoming-Changes-in-0.9.1.

(cherry picked from commit 425258054cb8e8657deefc97e8fb971613ff7c97)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15145
base-commit: e843b35e398878da7b809f7a65a1decabcce1125
