From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanagerapplet doesn't find icons as user package
Date: Sun, 28 Jan 2018 22:11:23 +0000
Message-ID: <32730.c361100836@nixpkgs.nixlore.dev>
In-Reply-To: <32730@nixpkgs.nixlore.dev>
References: <32730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32730#issuecomment-361100836
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using [dwm](https://dwm.suckless.org/) as wm. For more system info see host `argon` in https://github.com/Gerschtli/nixos-configurations

```sh
$> strings /proc/$(pidof nm-applet)/environ | grep XDG_DATA_DIRS
XDG_DATA_DIRS=/nix/store/d4iccmmp44q7xcjfjd0yxc5p8m92cqsm-network-manager-applet-1.4.6/share:/nix/store/mqcr7a7n0ry92dsw71hza7sy1026kyyx-gtk+3-3.22.21/share/gsettings-schemas/gtk+3-3.22.21:/nix/store/5x8lx5ky716gjyqfiv0kb2wmga4ivvcn-gsettings-desktop-schemas-3.24.0/share/gsettings-schemas/gsettings-desktop-schemas-3.24.0:/nix/store/d4iccmmp44q7xcjfjd0yxc5p8m92cqsm-network-manager-applet-1.4.6/share/gsettings-schemas/network-manager-applet-1.4.6:/run/opengl-driver/share:/run/opengl-driver-32/share:/etc/per-user-pkgs/tobias/share:/home/tobias/.nix-profile/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
```
