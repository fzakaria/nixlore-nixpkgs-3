From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribus: 1.4.6 -> 1.4.7
Date: Mon, 08 Oct 2018 18:43:19 +0000
Message-ID: <47912.c427939487@nixpkgs.nixlore.dev>
In-Reply-To: <47912@nixpkgs.nixlore.dev>
References: <47912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47912#issuecomment-427939487
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47912&attempt_id=665d945e-5d15-4716-b72e-b06ba3dde1f1)

Attempted: scribus

Partial log (click to expand)
```
shrinking /nix/store/na02djc1jc33db6lafg5mqfbf7s514vb-scribus-1.4.7/lib/scribus/plugins/libscribus13format.so
shrinking /nix/store/na02djc1jc33db6lafg5mqfbf7s514vb-scribus-1.4.7/lib/scribus/plugins/libcolorwheel.so
shrinking /nix/store/na02djc1jc33db6lafg5mqfbf7s514vb-scribus-1.4.7/lib/scribus/plugins/libpathcut.so
shrinking /nix/store/na02djc1jc33db6lafg5mqfbf7s514vb-scribus-1.4.7/lib/scribus/plugins/libpathfinder.so
shrinking /nix/store/na02djc1jc33db6lafg5mqfbf7s514vb-scribus-1.4.7/bin/scribus
gzipping man pages under /nix/store/na02djc1jc33db6lafg5mqfbf7s514vb-scribus-1.4.7/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/na02djc1jc33db6lafg5mqfbf7s514vb-scribus-1.4.7/lib  /nix/store/na02djc1jc33db6lafg5mqfbf7s514vb-scribus-1.4.7/bin
patching script interpreter paths in /nix/store/na02djc1jc33db6lafg5mqfbf7s514vb-scribus-1.4.7
checking for references to /build in /nix/store/na02djc1jc33db6lafg5mqfbf7s514vb-scribus-1.4.7...
```
