From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mfcj470dw: split into mfcj470dwlpr and mfcj470dwcupswrapper
Date: Sat, 17 Sep 2016 15:27:30 +0000
Message-ID: <18700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18700
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The package didn't work on 16.09.
mfcj470dwcupswrapper is under gpl2 while mfcj470dwlpr is unfree.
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Tried to follow brgenml1cupswrapper/brgenml1lpr where it made sense.
Printed one page over wireless.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18700
base-commit: 6776882b302dd7a58f14cf3e5451e9bb7d302c47
