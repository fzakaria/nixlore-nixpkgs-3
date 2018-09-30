From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-mapnik: Fix build
Date: Sun, 30 Sep 2018 15:03:12 +0000
Message-ID: <47557.c425727223@nixpkgs.nixlore.dev>
In-Reply-To: <47557@nixpkgs.nixlore.dev>
References: <47557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47557#issuecomment-425727223
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47557&attempt_id=72a193fc-ff69-4be2-b6c9-5e6ed814592b)

Attempted: mapnik

Partial log (click to expand)
```
shrinking /nix/store/s0kn240lmvw1slf5hxfbwz5lbl16520x-mapnik-3.0.20/lib/mapnik/input/postgis.input
shrinking /nix/store/s0kn240lmvw1slf5hxfbwz5lbl16520x-mapnik-3.0.20/lib/mapnik/input/sqlite.input
shrinking /nix/store/s0kn240lmvw1slf5hxfbwz5lbl16520x-mapnik-3.0.20/lib/mapnik/input/raster.input
shrinking /nix/store/s0kn240lmvw1slf5hxfbwz5lbl16520x-mapnik-3.0.20/lib/libmapnik.so.3.0.20
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s0kn240lmvw1slf5hxfbwz5lbl16520x-mapnik-3.0.20/lib  /nix/store/s0kn240lmvw1slf5hxfbwz5lbl16520x-mapnik-3.0.20/bin
patching script interpreter paths in /nix/store/s0kn240lmvw1slf5hxfbwz5lbl16520x-mapnik-3.0.20
/nix/store/s0kn240lmvw1slf5hxfbwz5lbl16520x-mapnik-3.0.20/bin/mapnik-config: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/s0kn240lmvw1slf5hxfbwz5lbl16520x-mapnik-3.0.20...
/nix/store/s0kn240lmvw1slf5hxfbwz5lbl16520x-mapnik-3.0.20
```
