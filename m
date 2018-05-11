From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Flatpak
Date: Fri, 11 May 2018 04:24:30 +0000
Message-ID: <33371.c388255998@nixpkgs.nixlore.dev>
In-Reply-To: <33371@nixpkgs.nixlore.dev>
References: <33371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33371#issuecomment-388255998
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33371&attempt_id=b1adac9e-c6c1-48eb-a1eb-e5c77da74229)

Attempted: flatpak, flatpak-builder, gnome3.gnome-software, xdg-desktop-portal, xdg-desktop-portal-gtk

Partial log (click to expand)
```
gzipping man pages under /nix/store/n81vwl2zqpgv3g6r2sl32wy1afpyljwc-gnome-software-3.28.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n81vwl2zqpgv3g6r2sl32wy1afpyljwc-gnome-software-3.28.1/lib  /nix/store/n81vwl2zqpgv3g6r2sl32wy1afpyljwc-gnome-software-3.28.1/libexec  /nix/store/n81vwl2zqpgv3g6r2sl32wy1afpyljwc-gnome-software-3.28.1/bin
patching script interpreter paths in /nix/store/n81vwl2zqpgv3g6r2sl32wy1afpyljwc-gnome-software-3.28.1
checking for references to /build in /nix/store/n81vwl2zqpgv3g6r2sl32wy1afpyljwc-gnome-software-3.28.1...
/nix/store/wvr0mcq4d6mb720k6arnsbgqnvk63spl-flatpak-0.11.7
/nix/store/5vygpzj12zzayb4c7h5msjy7x57fvghb-flatpak-builder-0.10.10
/nix/store/n81vwl2zqpgv3g6r2sl32wy1afpyljwc-gnome-software-3.28.1
/nix/store/4zyhs535ixj7i75n6iffhc6hajl5bzjj-xdg-desktop-portal-0.11
/nix/store/i58di5a37hn80yddwmwn0ycxzzv0w06p-xdg-desktop-portal-gtk-0.11
```
