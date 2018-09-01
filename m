From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: 0.5.2 -> 0.5.3
Date: Sat, 01 Sep 2018 11:46:10 +0000
Message-ID: <45899.c417853944@nixpkgs.nixlore.dev>
In-Reply-To: <45899@nixpkgs.nixlore.dev>
References: <45899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45899#issuecomment-417853944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45899&attempt_id=4307e0ee-5f5b-4301-a545-52ca1a6d26c1)

Attempted: navit

Partial log (click to expand)
```
shrinking /nix/store/vf5698mg1in8mcigglixnisavz405lw0-navit-0.5.3/lib64/navit/graphics/libgraphics_gtk_drawing_area.so
shrinking /nix/store/vf5698mg1in8mcigglixnisavz405lw0-navit-0.5.3/lib64/navit/font/libfont_freetype.so
shrinking /nix/store/vf5698mg1in8mcigglixnisavz405lw0-navit-0.5.3/bin/maptool
shrinking /nix/store/vf5698mg1in8mcigglixnisavz405lw0-navit-0.5.3/bin/navit
gzipping man pages under /nix/store/vf5698mg1in8mcigglixnisavz405lw0-navit-0.5.3/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vf5698mg1in8mcigglixnisavz405lw0-navit-0.5.3/lib64  /nix/store/vf5698mg1in8mcigglixnisavz405lw0-navit-0.5.3/bin
patching script interpreter paths in /nix/store/vf5698mg1in8mcigglixnisavz405lw0-navit-0.5.3
checking for references to /build in /nix/store/vf5698mg1in8mcigglixnisavz405lw0-navit-0.5.3...
moving /nix/store/vf5698mg1in8mcigglixnisavz405lw0-navit-0.5.3/lib64/* to /nix/store/vf5698mg1in8mcigglixnisavz405lw0-navit-0.5.3/lib
```
