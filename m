From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/41] xfce: update most packages
Date: Wed, 15 Apr 2020 18:01:56 +0000
Message-ID: <85318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85318
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- common-updater: change default development version check to false
- xfce.exo: 0.12.8 -> 0.12.11
- xfce.exo: add support for gtk2, besides gtk3
- xfce.gigolo: 0.5.0 -> 0.5.1
- xfce.parole: 1.0.4 -> 1.0.5
- xfce.thunar: 1.8.9 -> 1.8.14
- xfce.tumbler: 0.2.7 -> 0.2.8
- xfce.xfburn: 0.6.1 -> 0.6.2
- xfce.xfce4-battery-plugin: 1.1.2 -> 1.1.3
- xfce.xfce4-clipman-plugin: 1.4.3 -> 1.6.1
- xfce.xfce4-cpugraph-plugin: 1.0.5 -> 1.1.0
- xfce.xfce4-dict-plugin: remove
- xfce.xfce4-dict: 0.8.2 -> 0.8.3
- xfce.xfce4-embed-plugin: update meta and buildInputs
- xfce.xfce4-eyes-plugin: 4.4.4 -> 4.5.0
- xfce.xfce4-fsguard-plugin: 1.0.2 -> 1.1.1
- xfce.xfce4-genmon-plugin: 3.4.0 -> 4.0.2
- xfce.xfce4-hardware-monitor-plugin: update meta
- xfce.xfce4-icon-theme: update gtk dependency and add license
- xfce.xfce4-mailwatch-plugin: remove broken status
- xfce.xfce4-mpc-plugin: 0.4.5 -> 0.5.2
- xfce.xfce4-netload-plugin: 1.3.1 -> 1.3.2
- xfce.xfce4-netload-plugin: odd minor version number is not unstable
- xfce.xfce4-notes-plugin: 1.7.7 -> 1.8.1
- xfce.xfce4-notifyd: 0.4.4 -> 0.6.0
- xfce.xfce4-panel: 4.14.0 -> 4.14.3
- xfce.xfce4-power-manager: 1.6.5 -> 1.6.6
- xfce.xfce4-pulseaudio-plugin: 0.4.2 -> 0.4.3
- xfce.xfce4-screenshooter: 1.9.5 -> 1.9.7
- xfce.xfce4-sensors-plugin: 1.2.6 -> 1.3.92
- xfce.xfce4-session: 4.14.0 -> 4.14.2
- xfce.xfce4-settings: 4.14.0 -> 4.14.3
- xfce.xfce4-systemload-plugin: 1.1.2 -> 1.2.3
- xfce.xfce4-taskmanager: 1.2.2 -> 1.2.3
- xfce.xfce4-terminal: 0.8.8 -> 0.8.9.2
- xfce.xfce4-timer-plugin: 1.6.0 -> 1.7.0
- xfce.xfce4-vala-panel-appmenu-plugin: 0.6.94 -> 0.7.3
- xfce.xfce4-weather-plugin: 0.8.10 -> 0.10.1
- xfce.xfce4-windowck-plugin: 0.4.4 -> 0.4.6
- xfce.xfdashboard: 0.7.5 -> 0.7.7
- xfce.xfdesktop: 4.14.1 -> 4.14.2

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85318
base-commit: 07d622284d15969b7b7bbb9a8cecad102907c259
