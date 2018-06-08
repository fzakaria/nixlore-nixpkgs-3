From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 1.7.6 -> 1.8.0
Date: Fri, 08 Jun 2018 18:42:24 +0000
Message-ID: <41706.c395852389@nixpkgs.nixlore.dev>
In-Reply-To: <41706@nixpkgs.nixlore.dev>
References: <41706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41706#issuecomment-395852389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41706&attempt_id=061a36e8-d6eb-4811-aa15-debe3a1a82d3)

Attempted: harfbuzz

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5l66zvfqgh9g1a7x1zn9z6g9ypbip0jg-harfbuzz-1.8.0-dev
shrinking /nix/store/5l66zvfqgh9g1a7x1zn9z6g9ypbip0jg-harfbuzz-1.8.0-dev/bin/hb-ot-shape-closure
shrinking /nix/store/5l66zvfqgh9g1a7x1zn9z6g9ypbip0jg-harfbuzz-1.8.0-dev/bin/hb-subset
shrinking /nix/store/5l66zvfqgh9g1a7x1zn9z6g9ypbip0jg-harfbuzz-1.8.0-dev/bin/hb-shape
shrinking /nix/store/5l66zvfqgh9g1a7x1zn9z6g9ypbip0jg-harfbuzz-1.8.0-dev/bin/hb-view
strip is /nix/store/3ki967c3ij4zi1q9ycc3g1vfwr608nrb-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5l66zvfqgh9g1a7x1zn9z6g9ypbip0jg-harfbuzz-1.8.0-dev/lib  /nix/store/5l66zvfqgh9g1a7x1zn9z6g9ypbip0jg-harfbuzz-1.8.0-dev/bin
patching script interpreter paths in /nix/store/5l66zvfqgh9g1a7x1zn9z6g9ypbip0jg-harfbuzz-1.8.0-dev
checking for references to /build in /nix/store/5l66zvfqgh9g1a7x1zn9z6g9ypbip0jg-harfbuzz-1.8.0-dev...
/nix/store/gy1si80f0d8iax19xx0vihfiim3gpnnl-harfbuzz-1.8.0
```
