From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: build from Git tag (instead of dist tarball)
Date: Tue, 19 Jan 2021 10:56:22 +0000
Message-ID: <71375.c762766069@nixpkgs.nixlore.dev>
In-Reply-To: <71375@nixpkgs.nixlore.dev>
References: <71375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71375#issuecomment-762766069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 71375` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages_4_4.sysdig
- linuxPackages_4_9.sysdig
- linuxPackages_hardkernel_4_14.sysdig
- linuxPackages_hardkernel_latest.sysdig

  2 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  4 packages failed to build:

- linuxPackages-libre.sysdig
- oq
- plex-media-player
- vscode-extensions.vadimcn.vscode-lldb

  104 packages built:

- anki
- ankisyncd
- bash-my-aws
- cargo-download
- carnix
- celluloid
- chrome-gnome-shell
- code-server
- common-updater-scripts
- corectrl
- curaLulzbot
- curseradio
- disnix
- disnixos
- dune-release
- dydisnix
- element-desktop
- glslang
- google-cloud-sdk (google-cloud-sdk-gce)
- hydra-unstable
- i3-layout-manager
- imgur-screenshot
- jellyfin-mpv-shim
- jftui
- jq
- kodi-cli
- libplacebo
- linuxPackages.sysdig (linuxPackages_5_4.sysdig)
- linuxPackages_4_14.sysdig
- linuxPackages_4_19.sysdig
- linuxPackages_5_10.sysdig (linuxPackages_latest.sysdig)
- linuxPackages_5_9.sysdig
- linuxPackages_hardened.sysdig
- linuxPackages_latest-libre.sysdig
- linuxPackages_latest_hardened.sysdig
- linuxPackages_latest_xen_dom0.sysdig
- linuxPackages_latest_xen_dom0_hardened.sysdig
- linuxPackages_lqx.sysdig
- linuxPackages_testing_bcachefs.sysdig
- linuxPackages_xen_dom0.sysdig
- linuxPackages_xen_dom0_hardened.sysdig
- linuxPackages_zen.sysdig
- lorri
- lutris
- lutris-free
- lutris-unwrapped
- memtest86-efi
- minitube
- mnemosyne
- monado
- mpc-qt
- mpv
- mpv-unwrapped
- mpvScripts.mpris
- nix-prefetch
- nix-prefetch-docker
- nix-update
- nixFlakes (nixUnstable)
- nixos-generators
- nixos-rebuild
- nixpkgs-review
- ocamlformat (ocamlformat_0_15_0)
- ocamlformat_0_11_0
- ocamlformat_0_12
- ocamlformat_0_13_0
- ocamlformat_0_14_0
- ocamlformat_0_14_1
- ocamlformat_0_14_2
- ocamlformat_0_14_3
- pb_cli
- playonlinux
- plex-mpv-shim
- python37Packages.jq
- python37Packages.mpv
- python37Packages.yq
- python38Packages.jq
- python38Packages.mpv
- yq (python38Packages.yq)
- python39Packages.jq
- python39Packages.mpv
- python39Packages.yq
- qimgv
- qmplay2
- r2mod_cli
- rmount
- rofi-systemd
- slack-cli
- somafm-cli
- sublime-music
- sway-contrib.grimshot
- swiftshader
- sysdig
- systemfd
- todoman
- toml2nix
- tuijam
- twa
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.ms-vscode.cpptools
- vulkan-extension-layer
- vulkan-tools
- vulkan-tools-lunarg
- vulkan-validation-layers
- xrgears
