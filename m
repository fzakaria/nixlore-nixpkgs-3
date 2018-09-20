From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: disable synctexSupport by default
Date: Thu, 20 Sep 2018 18:56:23 +0000
Message-ID: <47033.c423294913@nixpkgs.nixlore.dev>
In-Reply-To: <47033@nixpkgs.nixlore.dev>
References: <47033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47033#issuecomment-423294913
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47033&attempt_id=0718edaa-16f6-4483-8656-54dd28251c6a)

Attempted: zathura

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i916i1rip1ydigqhwlbf7pv1ghnx0r68-zathura-pdf-mupdf-0.3.3
shrinking /nix/store/i916i1rip1ydigqhwlbf7pv1ghnx0r68-zathura-pdf-mupdf-0.3.3/lib/zathura/libpdf-mupdf.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i916i1rip1ydigqhwlbf7pv1ghnx0r68-zathura-pdf-mupdf-0.3.3/lib
patching script interpreter paths in /nix/store/i916i1rip1ydigqhwlbf7pv1ghnx0r68-zathura-pdf-mupdf-0.3.3
checking for references to /build in /nix/store/i916i1rip1ydigqhwlbf7pv1ghnx0r68-zathura-pdf-mupdf-0.3.3...
building '/nix/store/l46arswj6dcb47hjxbgr98m57q5kvfhg-zathura-with-plugins-0.4.0.drv'...
/nix/store/3bg5n8vilfz0490a17sfidapdjl79qfs-zathura-with-plugins-0.4.0
```
