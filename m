From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-themes-standard: 3.22.3 -> 3.27.90
Date: Wed, 14 Mar 2018 17:20:45 +0000
Message-ID: <36995.c373104786@nixpkgs.nixlore.dev>
In-Reply-To: <36995@nixpkgs.nixlore.dev>
References: <36995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36995#issuecomment-373104786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36995&attempt_id=12546ce1-5443-4bc0-84dc-9d353b276549)

Attempted: gnome-themes-standard

Partial log (click to expand)
```
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pzd9c992hca0kpkyav0m59vx2x7p27ns-gnome-themes-standard-3.27.90
shrinking /nix/store/pzd9c992hca0kpkyav0m59vx2x7p27ns-gnome-themes-standard-3.27.90/lib/gtk-2.0/2.10.0/engines/libadwaita.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pzd9c992hca0kpkyav0m59vx2x7p27ns-gnome-themes-standard-3.27.90/lib
patching script interpreter paths in /nix/store/pzd9c992hca0kpkyav0m59vx2x7p27ns-gnome-themes-standard-3.27.90
checking for references to /build in /nix/store/pzd9c992hca0kpkyav0m59vx2x7p27ns-gnome-themes-standard-3.27.90...
/nix/store/pzd9c992hca0kpkyav0m59vx2x7p27ns-gnome-themes-standard-3.27.90
```
