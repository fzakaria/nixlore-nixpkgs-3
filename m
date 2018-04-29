From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: 1.1.4 -> 1.1.5
Date: Sun, 29 Apr 2018 14:23:25 +0000
Message-ID: <39677.c385255185@nixpkgs.nixlore.dev>
In-Reply-To: <39677@nixpkgs.nixlore.dev>
References: <39677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39677#issuecomment-385255185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39677&attempt_id=85a42c43-f20d-4f37-bc65-da8d3e062779)

Attempted: tiled

Partial log (click to expand)
```
shrinking /nix/store/y93icl4n96z3ad5lwxf9pwdfxgmxs08k-tiled-1.1.5/bin/tmxrasterizer
shrinking /nix/store/y93icl4n96z3ad5lwxf9pwdfxgmxs08k-tiled-1.1.5/bin/automappingconverter
shrinking /nix/store/y93icl4n96z3ad5lwxf9pwdfxgmxs08k-tiled-1.1.5/bin/terraingenerator
gzipping man pages under /nix/store/y93icl4n96z3ad5lwxf9pwdfxgmxs08k-tiled-1.1.5/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y93icl4n96z3ad5lwxf9pwdfxgmxs08k-tiled-1.1.5/lib  /nix/store/y93icl4n96z3ad5lwxf9pwdfxgmxs08k-tiled-1.1.5/bin
patching script interpreter paths in /nix/store/y93icl4n96z3ad5lwxf9pwdfxgmxs08k-tiled-1.1.5
checking for references to /build in /nix/store/y93icl4n96z3ad5lwxf9pwdfxgmxs08k-tiled-1.1.5...
postPatchMkspecs
postPatchMkspecs
```
