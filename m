From: "aklt" <aklt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rox-filer: init at 2.11
Date: Wed, 10 Aug 2016 21:18:58 +0000
Message-ID: <17650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17650
X-GitHub-Login: aklt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I would like to run ROX-Filer
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @jagajaga @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17650
base-commit: 661415d4ebe11b8c9b9c973f6909237c4cb6e92d
