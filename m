From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt5ct: 0.30 -> 0.32
Date: Fri, 26 May 2017 12:27:27 +0000
Message-ID: <26120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26120
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[Changelogs](https://www.opendesktop.org/content/show.php?content=168066#updates-panel)

**0.32** 12 days ago

- added global menu support
- updated Czech translation
- updated Greek translation
- updated Russian translation

**0.31** 1 month ago

- added option "Toolbar button style"
- added option "Mouse wheel scroll lines"
- added test for minimal Qt version
- added Arabic translation
- using c++11 for source code
- fixed Qt 5.4 support
- updated Russian translation
- updated Bulgarian translation
- updated Dutch (Netherlands) translation
- updated Chinese (Taiwan) translation
- updated German translation
- updated Serbian translation
- updated Czech translation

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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26120
base-commit: 112f5229d823be266edaa5e64d38dc9199a68b29
