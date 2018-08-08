From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-gtk: 0.11 -> 0.99
Date: Wed, 08 Aug 2018 06:53:50 +0000
Message-ID: <44661.c411305442@nixpkgs.nixlore.dev>
In-Reply-To: <44661@nixpkgs.nixlore.dev>
References: <44661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44661#issuecomment-411305442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44661&attempt_id=a30f157e-b955-4a48-bc9a-bd68beb92522)

Attempted: xdg-desktop-portal-gtk

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mnq7644rv35zckjvd1z0wxjs3rnjlsw5-xdg-desktop-portal-gtk-0.99
shrinking /nix/store/mnq7644rv35zckjvd1z0wxjs3rnjlsw5-xdg-desktop-portal-gtk-0.99/libexec/xdg-desktop-portal-gtk
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mnq7644rv35zckjvd1z0wxjs3rnjlsw5-xdg-desktop-portal-gtk-0.99/lib  /nix/store/mnq7644rv35zckjvd1z0wxjs3rnjlsw5-xdg-desktop-portal-gtk-0.99/libexec
patching script interpreter paths in /nix/store/mnq7644rv35zckjvd1z0wxjs3rnjlsw5-xdg-desktop-portal-gtk-0.99
checking for references to /build in /nix/store/mnq7644rv35zckjvd1z0wxjs3rnjlsw5-xdg-desktop-portal-gtk-0.99...
/nix/store/mnq7644rv35zckjvd1z0wxjs3rnjlsw5-xdg-desktop-portal-gtk-0.99
```
