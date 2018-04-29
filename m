From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: 1.1.4 -> 1.1.5
Date: Sun, 29 Apr 2018 14:36:25 +0000
Message-ID: <39677.c385255952@nixpkgs.nixlore.dev>
In-Reply-To: <39677@nixpkgs.nixlore.dev>
References: <39677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39677#issuecomment-385255952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39677&attempt_id=4783a302-f219-466b-a6ee-da80eb81e27f)

Attempted: tiled

Partial log (click to expand)
```
shrinking /nix/store/6h85f4ysbyngn5pbgwrkp7sbdyg171r4-tiled-1.1.5/lib/tiled/plugins/libcsv.so
shrinking /nix/store/6h85f4ysbyngn5pbgwrkp7sbdyg171r4-tiled-1.1.5/lib/libtiled.so.1.0.0
gzipping man pages under /nix/store/6h85f4ysbyngn5pbgwrkp7sbdyg171r4-tiled-1.1.5/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6h85f4ysbyngn5pbgwrkp7sbdyg171r4-tiled-1.1.5/lib  /nix/store/6h85f4ysbyngn5pbgwrkp7sbdyg171r4-tiled-1.1.5/bin
patching script interpreter paths in /nix/store/6h85f4ysbyngn5pbgwrkp7sbdyg171r4-tiled-1.1.5
checking for references to /build in /nix/store/6h85f4ysbyngn5pbgwrkp7sbdyg171r4-tiled-1.1.5...
postPatchMkspecs
postPatchMkspecs
/nix/store/6h85f4ysbyngn5pbgwrkp7sbdyg171r4-tiled-1.1.5
```
