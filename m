From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update mcrl2
Date: Tue, 12 Apr 2016 10:52:32 +0000
Message-ID: <14618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14618
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [X] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` **Nothing depends on it**
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Hi there, this is my first attempt to contribute to nixpkgs. I packaged mcrl2, but discovered that a much older version was already packaged. 

Furthermore, I think that  location of `pkgs/applications/science/logic` is more appropriate than `pkgs/tools/misc/`.

If you agree with these changes, I'll squash the commits into one commit with the description `mcrl2: 2009.01 -> 2014.09`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14618
base-commit: ff223c1ca87242559e3e3c55aa5426dafabc7e38
