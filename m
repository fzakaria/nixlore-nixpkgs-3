From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Add more deepin packages
Date: Sat, 08 Sep 2018 15:47:34 +0000
Message-ID: <46373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46373
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Add [deepin-sound-theme](https://github.com/linuxdeepin/deepin-sound-theme) (the freedesktop sound theme for Deepin)
- Add [go-gir-generator](https://github.com/linuxdeepin/go-gir-generator) (Project go-gir-generator implements GObject-introspection based bindings generator for Go)
- Add [go-lib](https://github.com/linuxdeepin/go-lib) (Deepin GoLang Library is a library containing many useful go routines for things such as glib, gettext, archive, graphic,etc.)
- Add [go-dbus-generator](https://github.com/linuxdeepin/go-dbus-generator) (DBus Generator is static dbus binding tool for multipble languages.)
- Add [go-dbus-factory](https://github.com/linuxdeepin/go-dbus-factory) (GoLang DBus factory for the Deepin Desktop Environment)
- Add [dbus-factory](https://github.com/linuxdeepin/dbus-factory) (DBus Factory is a project which generates static dbus bindings for Golang and QML at build-time.)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46373
base-commit: b58a230c60c31effd8eac43cb3a88d172ee19b71
