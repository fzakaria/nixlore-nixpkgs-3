From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Flatpak
Date: Fri, 11 May 2018 04:30:53 +0000
Message-ID: <33371.c388256654@nixpkgs.nixlore.dev>
In-Reply-To: <33371@nixpkgs.nixlore.dev>
References: <33371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33371#issuecomment-388256654
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33371&attempt_id=bdd6d436-41e9-4a45-8335-4c2803b7d455)

Attempted: flatpak, flatpak-builder, gnome3.gnome-software, xdg-desktop-portal, xdg-desktop-portal-gtk

Partial log (click to expand)
```
shrinking /nix/store/44iifv7kb8d36ahas6agppr7q8lf9bg3-xdg-desktop-portal-gtk-0.11/libexec/xdg-desktop-portal-gtk
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/44iifv7kb8d36ahas6agppr7q8lf9bg3-xdg-desktop-portal-gtk-0.11/lib  /nix/store/44iifv7kb8d36ahas6agppr7q8lf9bg3-xdg-desktop-portal-gtk-0.11/libexec
patching script interpreter paths in /nix/store/44iifv7kb8d36ahas6agppr7q8lf9bg3-xdg-desktop-portal-gtk-0.11
checking for references to /build in /nix/store/44iifv7kb8d36ahas6agppr7q8lf9bg3-xdg-desktop-portal-gtk-0.11...
/nix/store/mxyss0bcgmd4i5x604figbpmyzdbpp4k-flatpak-0.11.7
/nix/store/1apalmnx46p73a4imx7am807s7jkc0s1-flatpak-builder-0.10.10
/nix/store/cc40khvbk74xfxiwd244q5khkgn75a5q-gnome-software-3.28.1
/nix/store/6cq2ikcizqmmwyvx5bfs4sa1abnfllhv-xdg-desktop-portal-0.11
/nix/store/44iifv7kb8d36ahas6agppr7q8lf9bg3-xdg-desktop-portal-gtk-0.11
```
