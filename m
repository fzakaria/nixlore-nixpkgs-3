From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] expat: 2.1.0 -> 2.1.1 (cherry-pick to 16.03)
Date: Wed, 18 May 2016 15:57:27 +0000
Message-ID: <15541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15541
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked from 66580778153da0ec5ebf3b845b753d8e3288dfb5. Should be tested before merging.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Also remove CVE patch merged upstream and enable tests.

(Cherry-picked from 66580778153da0ec5ebf3b845b753d8e3288dfb5 by falsifian.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15541
base-commit: 6ae66651ad18afb1b9b050206187e42584d2ea28
