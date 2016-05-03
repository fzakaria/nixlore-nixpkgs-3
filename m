From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] iptables: 1.4.21 -> 1.6.0
Date: Tue, 03 May 2016 18:32:34 +0000
Message-ID: <15198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15198
X-GitHub-Login: groxxda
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
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

**! Do not merge without #15196 !**
This was already here but reverted because of a bug in connman.
The bug is now fixed (See #15196), so we can reintroduce the chance.

I'm not sure if I've done it correctly (cherry-picking the original commit or if i should have reverted the "reverts update") :grey_question:

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15198
base-commit: 980bca286e4bc509fb4321b75481d9e683e5a1b4
