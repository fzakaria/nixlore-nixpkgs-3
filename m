From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snes9x-gtk: 1.54.1 -> 1.56.1
Date: Sat, 16 Jun 2018 01:13:29 +0000
Message-ID: <42085.c397776125@nixpkgs.nixlore.dev>
In-Reply-To: <42085@nixpkgs.nixlore.dev>
References: <42085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42085#issuecomment-397776125
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42085&attempt_id=6f332b23-2569-49c6-8804-4a610446e261)

Attempted: snes9x-gtk

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/anbznkhhx36y1ik5325gsxl6p3fvjpjk-snes9x-gtk-1.56.1
shrinking /nix/store/anbznkhhx36y1ik5325gsxl6p3fvjpjk-snes9x-gtk-1.56.1/bin/snes9x-gtk
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/anbznkhhx36y1ik5325gsxl6p3fvjpjk-snes9x-gtk-1.56.1/bin
patching script interpreter paths in /nix/store/anbznkhhx36y1ik5325gsxl6p3fvjpjk-snes9x-gtk-1.56.1
checking for references to /build in /nix/store/anbznkhhx36y1ik5325gsxl6p3fvjpjk-snes9x-gtk-1.56.1...
/nix/store/anbznkhhx36y1ik5325gsxl6p3fvjpjk-snes9x-gtk-1.56.1
```
