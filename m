From: "andsild" <andsild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] st: 0.6 -> 0.7
Date: Sat, 03 Sep 2016 12:35:18 +0000
Message-ID: <18255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18255
X-GitHub-Login: andsild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: first PR, sorry for any mistakes that might have been made
###### Motivation for this change

updating old software
###### Things done

Adding patch for delete key, from old bug; http://lists.suckless.org/dev/1212/13800.html
(the order of + and - operators are wrong)
Bump version from 0.6 -> 0.7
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

@viric was the old maintainer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18255
base-commit: 2ae5fb27239cbf75cee83c1396809d7acc6bbd8d
