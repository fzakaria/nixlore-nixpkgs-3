From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qtstyleplugins: init at 2016-12-01, kdecoration-viewer: init at 2015-08-20
Date: Sun, 11 Dec 2016 08:46:27 +0000
Message-ID: <21057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21057
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add packages useful for Qt5/KDE5 developers and customizers. 
- [qtstyleplugins](http://blog.qt.io/blog/2012/10/30/cleaning-up-styles-in-qt5-and-adding-fusion) bring back mostly classic widget styles, which are no more included into the main Qt5 repository.
- [kdecoration-viewer](https://blog.martin-graesslin.com/blog/2014/07/kdecoration2-the-road-ahead) allows to preview kdecoration2 based decorations for KDE5.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/21057
base-commit: a66b703f94e80215a46b10bbd613ae9c8d9d74ec
