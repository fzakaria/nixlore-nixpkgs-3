From: "lenaschoenburg" <lenaschoenburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [mathematica] 10.0.2 -> 11.0.1
Date: Wed, 23 Nov 2016 16:06:08 +0000
Message-ID: <20654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20654
X-GitHub-Login: lenaschoenburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Mathematica 11 was released a while ago. I left a nix expression for version 10.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20654
base-commit: ea743a97f5043ee47ff39ece8cb8464c80e6a107
