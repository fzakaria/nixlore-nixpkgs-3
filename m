From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use GTK3 by default where applicable
Date: Tue, 13 Sep 2016 12:45:43 +0000
Message-ID: <18559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18559
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #18498 merged there's still some work left with distinguishing packages which may benefit from using GTK3.

The list below contains packages which seem to support both GTK2 and GTK3 or do something strange (like using both gtk versions or using `libcanberra_gtk2` with GTK3).
Right now they are all set to use GTK2.

(feel free to fill in checkboxes if you make any changes): 
- [ ] `gegl`
- [ ] `gksu`
- [x] `gvfs`
- [ ] `geary`
- [ ] `pomodoro` (via caribou and ibus GTK immodules)
- [x] `kazam`
- [ ] `keybinder`
- [ ] `libgksu`
- [ ] `libreoffice`
- [x] `nvidia-x11`
- [ ] smth in `top-level/lua-packages.nix`
- [ ] `lxappearance`
- [ ] `mkcast`
- [ ] `mysql-workbench`
- [ ] `oneteam`
- [ ] `planetaryannihilation`
- [ ] `scilab`
- [ ] `slurm`
- [x] `spice-gtk`
- [ ] `tango-icon-theme`
- [ ] `vivaldi`
- [ ] `workrave`
- [ ] `atom/env.nix`
- [ ] `celestia`
- [ ] `chromedriver`
- [ ] `bluez5`
- [ ] `java/classpath.nix`
- [ ] `python-notify` (?)
- [ ] `desmume`
- [ ] `dia`
- [ ] `pango` from haskell
- [ ] `factor-lang`
- [x] `firefox-bin`
- [ ] `gnome-shell`
- [x] `guake`
- [ ] `guileGnome` in toplevel
- [ ] `MonoAddins`
- [ ] `node-webkit`
- [ ] `tangogps`
- [x] `terminator`
- [ ] `thrust`
- [x] `thunderbird-bin`
- [x] `totem`
- [ ] `wicd`
- [ ] `wine`
- [x] `libcanberra_kde`
- [x] `libcanberra_gtk3`
- [ ] `aumix`
- [x] `wireshark`
- [x] `libinfinity`
- [ ] `radare`
- [ ] `mtr`
- [ ] `chromium`
- [ ] `emacs24`
- [x] `emacs25`
- [ ] `pinentry` (see references below)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18559
