From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [WIP] plasma5: 5.17.5 -> 5.18.5
Date: Tue, 07 Apr 2020 17:31:39 +0000
Message-ID: <84542.c610520906@nixpkgs.nixlore.dev>
In-Reply-To: <84542@nixpkgs.nixlore.dev>
References: <84542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84542#issuecomment-610520906
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review output:

```
https://github.com/NixOS/nixpkgs/pull/84542
4 package marked as broken and skipped:
gazeboSimulator.sdformat gazeboSimulator.sdformat3 kst linuxPackages_hardkernel_4_14.systemtap

3 package failed to build:
deepin.dde-kwin deepin.startdde kdecoration-viewer

54 package built:
bluedevil breeze-grub breeze-gtk breeze-plymouth breeze-qt5 digikam discover kactivitymanagerd kde-cli-tools kde-gtk-config kde2-decoration kdeApplications.kdenlive kdeApplications.spectacle kdeplasma-addons kdev-php kdev-python kdevelop kdevelop-unwrapped kgamma5 kinfocenter kmenuedit krohnkite kscreen kscreenlocker ksshaskpass ksysguard kwallet-pam kwayland-integration kwin kwin-tiling kwrited plasma5.kdecoration plasma5.khotkeys plasma5.libkscreen plasma5.libksysguard lxqt.lxqt-config milou oxygen plasma-applet-volumewin7mixer plasma-browser-integration plasma-desktop plasma-integration plasma-nm plasma-pa plasma-vault plasma-workspace plasma-workspace-wallpapers plasma5.polkit-kde-agent plasma5.powerdevil plasma5.sddm-kcm plasma5.systemsettings plasma5.user-manager plasma5.xdg-desktop-portal-kde wacomtablet

```
