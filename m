From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/46] [wip] Various GNOME 3.26 libraries: update
Date: Thu, 12 Oct 2017 22:07:59 +0000
Message-ID: <30371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30371
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
These libraries were updated as a part of the [GNOME 3.26 pull request](https://github.com/NixOS/nixpkgs/pull/29392) but they can actually be used independently. Since pull requests updating many of these packages started to pop up, I decided to submit those changes to prevent duplication of effort.

##### Updated libraries

* appstream-glib
* clutter_gtk
* colord
* fwup
* glib_networking
* glibmm
* gnome3.dconf
* gnome3.folks
* gnome3.gjs
* gnome3.grilo
* gnome3.grilo-plugins
* gnome3.libpeas
* gnome3.libgdata
* gnome3.libgepub
* gnome3.libgxps
* gnome3.libzapojit
* gnome3.mutter
* gnome3.nautilus-sendto
* gnome3.totem-pl-parser
* gnome3.vte
* gobjectIntrospection
* granite
* gstreamer
* gusb
* gvfs
* json_glib
* libchamplain
* libevdev
* libgtop
* libgudev
* libical
* libinput
* librsvg
* libwacom
* libxkbcommon
* networkmanagerapplet
* ostree
* packagekit
* spice_gtk
* spice_protocol
* spidermonkey_52
* telepathy_glib
* xf86_input_wacom
* zeitgeist

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30371
base-commit: 68d4912ea55c0568f2d5f18da3c30e86a0b67b6f
