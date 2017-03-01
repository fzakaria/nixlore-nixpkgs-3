From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qt5ct: 0.24 -> 0.30
Date: Wed, 01 Mar 2017 13:08:09 +0000
Message-ID: <23333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23333
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There are new releases.

[Changelog:](https://www.linux-apps.com/p/1131604/)

**0.30**

fixed crash on nonexistent style in qt5ct.conf
fixed issue with KDE color themes
updated documentation
updated Bulgarian translation
updated French translation

**0.29**

fixed libqt5ct-style.so installation path
updated Greek translation

**0.28**

added Qt 5.8 support
added qt5ct proxy-style plugin
added Serbian translation
updated Bulgarian translation
updated Italian translation
updated Russian translation
updated Dutch (Netherlands) translation
updated Czech translation
updated German translation
updated Chinese (Taiwan) translation

**0.27**

added D-Bus tray support
added feature to disable debug output
updated documentation

**0.26**

fixed stellarium compatibility
updated French translation
updated Greek translation

**0.25**

added environment variables verification
added Frensh translation
updated Slovak translation
updated Russian translation
updated Czech translation
updated German translation
updated Dutch (Netherlands) translation
updated Polish translation
updated Chinese (Taiwan) translation

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23333
base-commit: 8b512b10c7169deb4a0158718de95c04e93eac15
