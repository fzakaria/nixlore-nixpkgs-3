From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: add supports, xkdb, and many fixes
Date: Sun, 26 Aug 2018 18:54:35 +0000
Message-ID: <45657.c416060445@nixpkgs.nixlore.dev>
In-Reply-To: <45657@nixpkgs.nixlore.dev>
References: <45657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45657#issuecomment-416060445
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45657&attempt_id=a97af398-5ba4-472d-bd83-f000600783b8)

Attempted: navit

Partial log (click to expand)
```
shrinking /nix/store/9aa7j8zgvydy1dcpd8433zq0w8fa58cl-navit-0.5.1/lib64/navit/graphics/libgraphics_gtk_drawing_area.so
shrinking /nix/store/9aa7j8zgvydy1dcpd8433zq0w8fa58cl-navit-0.5.1/lib64/navit/font/libfont_freetype.so
shrinking /nix/store/9aa7j8zgvydy1dcpd8433zq0w8fa58cl-navit-0.5.1/bin/maptool
shrinking /nix/store/9aa7j8zgvydy1dcpd8433zq0w8fa58cl-navit-0.5.1/bin/navit
gzipping man pages under /nix/store/9aa7j8zgvydy1dcpd8433zq0w8fa58cl-navit-0.5.1/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9aa7j8zgvydy1dcpd8433zq0w8fa58cl-navit-0.5.1/lib64  /nix/store/9aa7j8zgvydy1dcpd8433zq0w8fa58cl-navit-0.5.1/bin
patching script interpreter paths in /nix/store/9aa7j8zgvydy1dcpd8433zq0w8fa58cl-navit-0.5.1
checking for references to /build in /nix/store/9aa7j8zgvydy1dcpd8433zq0w8fa58cl-navit-0.5.1...
moving /nix/store/9aa7j8zgvydy1dcpd8433zq0w8fa58cl-navit-0.5.1/lib64/* to /nix/store/9aa7j8zgvydy1dcpd8433zq0w8fa58cl-navit-0.5.1/lib
```
