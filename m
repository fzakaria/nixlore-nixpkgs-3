From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/30] Update deepin packages
Date: Wed, 13 Nov 2019 11:30:39 +0000
Message-ID: <73336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73336
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update the Deepin Desktop Environment packages to the latest versions.

- deepin.[disomaster](https://github.com/linuxdeepin/disomaster): init at [5.0.0](https://github.com/linuxdeepin/disomaster)
- deepin.dde-api: 3.18.4.1 -> [5.0.0](https://github.com/linuxdeepin/dde-api/releases)
- deepin.dde-calendar: 1.2.10 -> [5.0.1](https://github.com/linuxdeepin/dde-calendar/releases)
- deepin.dde-control-center: 4.10.11 -> [5.0.0](https://github.com/linuxdeepin/dde-control-center/releases)
- deepin.dde-daemon: 3.27.2.6 -> [5.0.0](https://github.com/linuxdeepin/dde-daemon/releases)
- deepin.dde-dock: 4.10.3 -> [5.0.0](https://github.com/linuxdeepin/dde-dock/releases)
- deepin.dde-file-manager: 4.8.6.4 -> [5.0.0](https://github.com/linuxdeepin/dde-file-manager/releases)
- deepin.dde-launcher: 4.6.13 -> [5.0.0](https://github.com/linuxdeepin/dde-launcher/releases)
- deepin.dde-network-utils: 0.1.4 -> [5.0.1](https://github.com/linuxdeepin/dde-network-utils/releases)
- deepin.dde-polkit-agent: 0.2.10 -> [5.0.0](https://github.com/linuxdeepin/dde-polkit-agent/releases)
- deepin.dde-qt-dbus-factory: 1.1.5 -> [5.0.1](https://github.com/linuxdeepin/dde-qt-dbus-factory/releases)
- deepin.dde-session-ui: 4.9.12 -> [5.0.0](https://github.com/linuxdeepin/dde-session-ui/releases)
- deepin.deepin-anything: 0.1.0 -> [5.0.1](https://github.com/linuxdeepin/deepin-anything/releases)
- deepin.deepin-calculator: 1.0.11 -> [5.0.1](https://github.com/linuxdeepin/deepin-calculator/releases)
- deepin.deepin-desktop-base: 2019.06.19 -> [2019.07.10](https://github.com/linuxdeepin/deepin-desktop-base/releases)
- deepin.deepin-desktop-schemas: 3.13.6 -> [3.13.9](https://github.com/linuxdeepin/deepin-desktop-schemas/releases)
- deepin.deepin-image-viewer: 1.3.17 -> [5.0.0](https://github.com/linuxdeepin/deepin-image-viewer/releases)
- deepin.deepin-movie-reborn: 3.2.24 -> [5.0.0](https://github.com/linuxdeepin/deepin-movie-reborn/releases)
- deepin.deepin-screenshot: 4.2.1 -> [5.0.0](https://github.com/linuxdeepin/deepin-screenshot/releases)
- deepin.deepin-shortcut-viewer: 1.3.5 -> [5.0.0](https://github.com/linuxdeepin/deepin-shortcut-viewer/releases)
- deepin.deepin-terminal: 3.2.6 -> [5.0.0](https://github.com/linuxdeepin/deepin-terminal/releases)
- deepin.dpa-ext-gnomekeyring: 0.1.0 -> [5.0.1](https://github.com/linuxdeepin/dpa-ext-gnomekeyring/releases)
- deepin.dtkcore: 2.0.14 -> [2.1.1](https://github.com/linuxdeepin/dtkcore/releases)
- deepin.dtkwidget: 2.0.14 -> [2.1.1](https://github.com/linuxdeepin/dtkwidget/releases)
- deepin.dtkwm: 2.0.11 -> [2.0.12](https://github.com/linuxdeepin/dtkwm/releases)
- deepin.go-dbus-generator: 0.6.6 -> [5.0.0](https://github.com/linuxdeepin/go-dbus-generator/releases)
- deepin.go-lib: 1.10.2 -> [5.0.0](https://github.com/linuxdeepin/go-lib/releases)
- deepin.qcef: 1.1.6 -> [1.1.7](https://github.com/linuxdeepin/qcef/releases)
- deepin.qt5integration: 0.3.12 -> [5.0.0](https://github.com/linuxdeepin/qt5integration/releases)
- deepin.udisks2-qt5: 0.0.1 -> [5.0.0](https://github.com/linuxdeepin/udisks2-qt5/releases)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73336
base-commit: c7af822248be20413a89681be20bba56eeacbdd5
