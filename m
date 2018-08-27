From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: fix plugins
Date: Mon, 27 Aug 2018 21:56:51 +0000
Message-ID: <45687.c416382277@nixpkgs.nixlore.dev>
In-Reply-To: <45687@nixpkgs.nixlore.dev>
References: <45687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45687#issuecomment-416382277
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45687&attempt_id=0adcbdcd-4a55-4f69-b0eb-52d32ce1ff72)

Attempted: navit

Partial log (click to expand)
```
shrinking /nix/store/zwn33kq3hzg1p368dkym7hdzhqr8m0mv-navit-0.5.1/lib64/navit/graphics/libgraphics_gtk_drawing_area.so
shrinking /nix/store/zwn33kq3hzg1p368dkym7hdzhqr8m0mv-navit-0.5.1/lib64/navit/font/libfont_freetype.so
shrinking /nix/store/zwn33kq3hzg1p368dkym7hdzhqr8m0mv-navit-0.5.1/bin/maptool
shrinking /nix/store/zwn33kq3hzg1p368dkym7hdzhqr8m0mv-navit-0.5.1/bin/navit
gzipping man pages under /nix/store/zwn33kq3hzg1p368dkym7hdzhqr8m0mv-navit-0.5.1/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zwn33kq3hzg1p368dkym7hdzhqr8m0mv-navit-0.5.1/lib64  /nix/store/zwn33kq3hzg1p368dkym7hdzhqr8m0mv-navit-0.5.1/bin
patching script interpreter paths in /nix/store/zwn33kq3hzg1p368dkym7hdzhqr8m0mv-navit-0.5.1
checking for references to /build in /nix/store/zwn33kq3hzg1p368dkym7hdzhqr8m0mv-navit-0.5.1...
moving /nix/store/zwn33kq3hzg1p368dkym7hdzhqr8m0mv-navit-0.5.1/lib64/* to /nix/store/zwn33kq3hzg1p368dkym7hdzhqr8m0mv-navit-0.5.1/lib
```
