From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapnik: 3.0.20 -> 3.0.21
Date: Sun, 14 Oct 2018 13:20:50 +0000
Message-ID: <48398.c429625987@nixpkgs.nixlore.dev>
In-Reply-To: <48398@nixpkgs.nixlore.dev>
References: <48398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48398#issuecomment-429625987
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48398&attempt_id=e81548ff-089e-4093-935c-a2cce7518372)

Attempted: mapnik

Partial log (click to expand)
```
shrinking /nix/store/xc0kmgwvd45kf3hypg4w0ffybvwz8wj4-mapnik-3.0.21/lib/mapnik/input/gdal.input
shrinking /nix/store/xc0kmgwvd45kf3hypg4w0ffybvwz8wj4-mapnik-3.0.21/bin/mapnik-index
shrinking /nix/store/xc0kmgwvd45kf3hypg4w0ffybvwz8wj4-mapnik-3.0.21/bin/mapnik-render
shrinking /nix/store/xc0kmgwvd45kf3hypg4w0ffybvwz8wj4-mapnik-3.0.21/bin/shapeindex
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xc0kmgwvd45kf3hypg4w0ffybvwz8wj4-mapnik-3.0.21/lib  /nix/store/xc0kmgwvd45kf3hypg4w0ffybvwz8wj4-mapnik-3.0.21/bin
patching script interpreter paths in /nix/store/xc0kmgwvd45kf3hypg4w0ffybvwz8wj4-mapnik-3.0.21
/nix/store/xc0kmgwvd45kf3hypg4w0ffybvwz8wj4-mapnik-3.0.21/bin/mapnik-config: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/xc0kmgwvd45kf3hypg4w0ffybvwz8wj4-mapnik-3.0.21...
/nix/store/xc0kmgwvd45kf3hypg4w0ffybvwz8wj4-mapnik-3.0.21
```
