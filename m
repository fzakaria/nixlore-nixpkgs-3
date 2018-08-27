From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: add supports, xkdb, and many fixes
Date: Mon, 27 Aug 2018 10:35:11 +0000
Message-ID: <45657.c416185631@nixpkgs.nixlore.dev>
In-Reply-To: <45657@nixpkgs.nixlore.dev>
References: <45657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45657#issuecomment-416185631
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45657&attempt_id=b3821a2a-5bfc-4cee-9794-80ef3e9d5746)

Attempted: navit

Partial log (click to expand)
```
shrinking /nix/store/0yjmwrgn39jh2i16c5gs85av4b32mydz-navit-0.5.1/lib64/navit/graphics/libgraphics_gtk_drawing_area.so
shrinking /nix/store/0yjmwrgn39jh2i16c5gs85av4b32mydz-navit-0.5.1/lib64/navit/font/libfont_freetype.so
shrinking /nix/store/0yjmwrgn39jh2i16c5gs85av4b32mydz-navit-0.5.1/bin/maptool
shrinking /nix/store/0yjmwrgn39jh2i16c5gs85av4b32mydz-navit-0.5.1/bin/navit
gzipping man pages under /nix/store/0yjmwrgn39jh2i16c5gs85av4b32mydz-navit-0.5.1/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0yjmwrgn39jh2i16c5gs85av4b32mydz-navit-0.5.1/lib64  /nix/store/0yjmwrgn39jh2i16c5gs85av4b32mydz-navit-0.5.1/bin
patching script interpreter paths in /nix/store/0yjmwrgn39jh2i16c5gs85av4b32mydz-navit-0.5.1
checking for references to /build in /nix/store/0yjmwrgn39jh2i16c5gs85av4b32mydz-navit-0.5.1...
moving /nix/store/0yjmwrgn39jh2i16c5gs85av4b32mydz-navit-0.5.1/lib64/* to /nix/store/0yjmwrgn39jh2i16c5gs85av4b32mydz-navit-0.5.1/lib
```
