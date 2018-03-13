From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Tue, 13 Mar 2018 02:32:14 +0000
Message-ID: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Depends on https://github.com/NixOS/nixpkgs/pull/36326, https://github.com/NixOS/nixpkgs/pull/35513, https://github.com/NixOS/nixpkgs/pull/37050, https://github.com/NixOS/nixpkgs/pull/36312.

There will be a lot of packages with missing `meson`. I also removed `gobjectIntrospection` from `libsoup`’s `propagatedBuildInputs`, so it might be needed in more places.

###### Changelogs checked
- [x] adwaita-icon-theme: 3.26.1 → 3.27.90
- [x] aisleriot: 3.22.4 → 3.22.5
- [x] anjuta: 3.26.0 → 3.28.0
- [x] baobab: 3.26.1 → 3.28.0
- [x] cheese: 3.26.0 → 3.28.0
- [x] clutter-gst: 3.0.24 → 3.0.26
- [x] dconf: 0.26.1 → 0.27.1
- [x] dconf-editor: 3.26.2 → 3.28.0
- [x] devhelp: 3.26.1 → 3.28.0
- [x] empathy: 3.12.14 → 3.25.90
- [x] eog: 3.26.2 → 3.28.0
- [x] epiphany: 3.26.6 → 3.28.0.1
- [x] evince: 3.26.0 → 3.28.0
- [x] evolution: 3.26.6 → 3.28.0
- [x] evolution-data-server: 3.26.6 → 3.28.0
- [x] file-roller: 3.26.2 → 3.28.0
- [x] five-or-more: 3.26.0 → 3.28.0
- [x] four-in-a-row: 3.22.2 → 3.28.0
- [x] gcr: 3.20.0 → 3.28.0
- [x] gdl: 3.26.0 → 3.28.0
- [x] gdm: 3.26.2.1 → 3.27.92
- [x] gedit: 3.22.1 → 3.28.0
- [x] geocode-glib: 3.24.0 → 3.25.4.1
- [x] gjs: 1.50.4 → 1.52.0
- [x] glade: 3.20.4 → 3.22.0
- [x] gnome-backgrounds: 3.26.2 → 3.27.90
- [x] gnome-bluetooth: 3.26.1 → 3.28.0
- [x] gnome-boxes: 3.26.2 → 3.27.92
- [x] gnome-calculator: 3.26.0 → 3.28.0
- [x] gnome-calendar: 3.26.3 → 3.28.0
- [x] gnome-characters: 3.26.2 → 3.28.0
- [x] gnome-chess: 3.26.0 → 3.28.0
- [x] gnome-clocks: 3.26.1 → 3.28.0
- [x] gnome-color-manager: 3.26.0 → 3.28.0
- [x] gnome-contacts: 3.26.1 → 3.28.0
- [x] gnome-control-center: 3.26.2 → 3.28.0
- [x] gnome-desktop: 3.26.2 → 3.28.0
- [x] gnome-devel-docs: 3.26.0 → 3.28.0
- [x] gnome-disk-utility: 3.26.2 → 3.28.0
- [x] gnome-documents: 3.26.2 → 3.27.92
- [x] gnome-font-viewer: 3.26.0 → 3.27.90
- [x] gnome-getting-started-docs: 3.26.2 → 3.28.0
- [x] gnome-keyring: 3.20.1 → 3.28.0.1
- [x] gnome-klotski: 3.22.2 → 3.22.3
- [x] gnome-logs: 3.26.3 → 3.28.0
- [x] gnome-maps: 3.26.2 → 3.28.0
- [x] gnome-mines: 3.26.0 → 3.28.0
- [x] gnome-music: 3.26.2 → 3.28.0
- [x] gnome-online-accounts: 3.26.2 → 3.27.92
- [x] gnome-packagekit: 3.26.0 → 3.28.0
- [x] gnome-photos: 3.26.3 → 3.27.92
- [x] gnome-robots: 3.22.2 → 3.22.3
- [x] gnome-session: 3.26.1 → 3.27.92
- [x] gnome-settings-daemon: 3.26.2 → 3.28.0
- [x] gnome-shell: 3.26.2 → 3.28.0
- [x] gnome-shell-extensions: 3.26.2 → 3.28.0
- [x] gnome-software: 3.26.7 → 3.28.0
- [x] gnome-sudoku: 3.26.0 → 3.28.0
- [x] gnome-system-monitor: 3.26.0 → 3.28.0
- [x] gnome-terminal: 3.26.2 → 3.28.0
- [x] gnome-themes-standard: 3.22.3 → 3.27.90
- [x] gnome-tweak-tool: 3.26.4 → 3.27.3
- [x] gnome-user-docs: 3.26.2.1 → 3.28.0
- [x] gnome-user-share: 3.18.3 → 3.27.90
- [x] gsettings-desktop-schemas: 3.24.1 → 3.28.0
- [x] gspell: 1.6.1 → 1.8.0
- [x] gtksourceview: 3.24.6 → 4.0.0
- [x] gtksourceviewmm: 3.21.2 → 3.21.3
- [x] gucharmap: 10.0.3 → 10.0.4
- [x] gvfs: 1.34.2.1 → 1.36.0
- [x] libgnome-games-support: 1.2.3 → 1.4.0
- [x] libgweather: 3.26.1 → 3.28.0
- [x] libhttpseverywhere: 0.8.0 → 0.8.1
- [x] lightsoff: 3.26.0 → 3.28.0
- [x] mutter: 3.26.2 → 3.28.0
- [x] nautilus: 3.26.2 → 3.27.92.1
- [x] orca: 3.26.0 → 3.27.91
- [x] polari: 3.26.2 → 3.28.0
- [x] shotwell: 0.27.4 → 0.28.0
- [x] simple-scan: 3.26.3 → 3.28.0
- [x] swell-foop: 3.26.0 → 3.28.0
- [x] vte: 0.50.2 → 0.52.0
- [x] yelp: 3.26.0 → 3.28.0
- [x] yelp-tools: 3.18.0 → 3.28.0
- [x] yelp-xsl: 3.20.1 → 3.28.0
- [x] zenity: 3.26.0 → 3.28.0

###### Packages missing
- [x] enchant2
- [x] libdazzle
- [x] gnome-usage
- [ ] gnome-recipes

###### Broken packages
- [ ] gvfs: non-deterministic failure, possible improper dependency chain in build, [build log](https://hydra.nixos.org/build/71515704/nixlog/2), [upstream bug](https://bugzilla.gnome.org/show_bug.cgi?id=794549)
- [ ] orca through liblous: [build log](https://hydra.nixos.org/build/71560687/nixlog/1), [upstream bug](https://github.com/liblouis/liblouis/issues/544)
- [ ] webkitgtk: non-deterministic failure, [build log](https://nix-cache.s3.amazonaws.com/log/xfy72vycyzrb0rg39s32gq92dmdbkprv-webkitgtk-2.20.0.drv), [upstream bug](https://bugs.webkit.org/show_bug.cgi?id=183788)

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
Hydra jobset: https://hydra.nixos.org/jobset/nixpkgs/gnome

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36893
base-commit: e468c04383061590d949f2fcb360926cc88085c7
