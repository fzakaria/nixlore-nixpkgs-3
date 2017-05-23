From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] efl: 1.19.0 -> 1.19.1
Date: Tue, 23 May 2017 17:50:34 +0000
Message-ID: <26027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26027
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to new release.

[News](https://www.enlightenment.org/news/efl-1.19.1):

Fixes:
- elm_image: Fix file_set when preload is disabled
- elm_code: Fix selection,start signal
- build: bump minimum version requirement of gnutls to 3.3.6 (T5437)
- bump minimum version requirement of freetype2 to 16.2.10 which equals release 2.5.0.1 (T5437)
- evas/elm: Fix bad propagation of ON_HOLD flag
- evas render: Fix issue with map render
- nstate: correct the legacy class name
- check: fix efl_ui_check_selected_set() API
- elm_code : LINE_APPEND Render fix
- elm_code: Fix crash on tabs in long lines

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
GitHub: https://github.com/NixOS/nixpkgs/pull/26027
base-commit: 81319583bc5e12e7d9e10d2bfd005914cd717598
