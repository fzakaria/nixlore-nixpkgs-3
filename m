From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-mapnik: Fix build
Date: Sun, 30 Sep 2018 15:30:57 +0000
Message-ID: <47557.c425729110@nixpkgs.nixlore.dev>
In-Reply-To: <47557@nixpkgs.nixlore.dev>
References: <47557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47557#issuecomment-425729110
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47557&attempt_id=7f0347ab-b981-4c78-a674-203ca0d4d2ec)

Attempted: mapnik

Partial log (click to expand)
```
shrinking /nix/store/s8kwjhw77hydj5pcwfv5x5akqnbxxqsp-mapnik-3.0.20/lib/mapnik/input/geojson.input
shrinking /nix/store/s8kwjhw77hydj5pcwfv5x5akqnbxxqsp-mapnik-3.0.20/lib/mapnik/input/gdal.input
shrinking /nix/store/s8kwjhw77hydj5pcwfv5x5akqnbxxqsp-mapnik-3.0.20/lib/mapnik/input/csv.input
shrinking /nix/store/s8kwjhw77hydj5pcwfv5x5akqnbxxqsp-mapnik-3.0.20/lib/libmapnik.so.3.0.20
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s8kwjhw77hydj5pcwfv5x5akqnbxxqsp-mapnik-3.0.20/lib  /nix/store/s8kwjhw77hydj5pcwfv5x5akqnbxxqsp-mapnik-3.0.20/bin
patching script interpreter paths in /nix/store/s8kwjhw77hydj5pcwfv5x5akqnbxxqsp-mapnik-3.0.20
/nix/store/s8kwjhw77hydj5pcwfv5x5akqnbxxqsp-mapnik-3.0.20/bin/mapnik-config: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/s8kwjhw77hydj5pcwfv5x5akqnbxxqsp-mapnik-3.0.20...
/nix/store/s8kwjhw77hydj5pcwfv5x5akqnbxxqsp-mapnik-3.0.20
```
