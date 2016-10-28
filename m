From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP gtk3: 3.22.1 -> 3.22.2
Date: Fri, 28 Oct 2016 13:58:40 +0000
Message-ID: <19945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19945
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change (:warning: WIP)
- Several improvements to the win32 theme
- Deprecations have been added for APIs that will be removed
  in GTK+ 4
- Bug fixes:
  - 767713 Fullscreen in wayland is buggy
  - 771320 Maps widget is displayed at wrong position inside gnome-contacts
  - 772345 placesviewrow: busy_spinner when visible offsets the rest of the...
  - 772389 Appending a character to a GtkEntry control in overwrite mode ri...
  - 772415 Avoid calling eglGetDisplay
  - 772552 Deprecate gtk_menu_popup
  - 772683 Usage of FALSE instead of gint in glarea demo
  - 772695 Show the keyboard shortcuts from left to right even in RTL
  - 772775 menu bindings needs attribute to force LTR for horizontal-button...
  - 772859 Fix memory leaks in implementations of common widgets
  - 772922 GtkMenu: Try using gdk_window_move_to_rect() more often
  - 772926 shortcutswindow: working version of set_section_name()
  - 773029 style-set signal problem
  - 773082 overlay: Document availability of properties
  - 773113 tests: fix clipboard test by loading correct icon
  - 773180 Don't second-guess whether our GDK GL context is GLES
  - 773246 Typo in css color definitions documentation 
###### Things done
- [ ] Tested using sandboxing
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

:warning: neither built nor tested

/cc @groxxda @lethalman

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19945
base-commit: 23dbb1a23a113782ec960060448d447b6861cac7
