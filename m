From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwts: 18.06.02 -> 18.07.00
Date: Wed, 08 Aug 2018 23:58:49 +0000
Message-ID: <44777.c411592150@nixpkgs.nixlore.dev>
In-Reply-To: <44777@nixpkgs.nixlore.dev>
References: <44777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44777#issuecomment-411592150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44777&attempt_id=59db47b8-44b7-411f-88b0-1d375c36fe43)

Attempted: fwts

Partial log (click to expand)
```
shrinking /nix/store/r2nw1nmsajkm9bsd6az0h1m1j7l81xf6-fwts-18.07.00/bin/fwts
shrinking /nix/store/r2nw1nmsajkm9bsd6az0h1m1j7l81xf6-fwts-18.07.00/lib/fwts/libfwtsacpica.so.1.0.0
shrinking /nix/store/r2nw1nmsajkm9bsd6az0h1m1j7l81xf6-fwts-18.07.00/lib/fwts/libfwts.so.1.0.0
shrinking /nix/store/r2nw1nmsajkm9bsd6az0h1m1j7l81xf6-fwts-18.07.00/lib/fwts/libfwtsiasl.so.1.0.0
gzipping man pages under /nix/store/r2nw1nmsajkm9bsd6az0h1m1j7l81xf6-fwts-18.07.00/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r2nw1nmsajkm9bsd6az0h1m1j7l81xf6-fwts-18.07.00/lib  /nix/store/r2nw1nmsajkm9bsd6az0h1m1j7l81xf6-fwts-18.07.00/bin
patching script interpreter paths in /nix/store/r2nw1nmsajkm9bsd6az0h1m1j7l81xf6-fwts-18.07.00
checking for references to /build in /nix/store/r2nw1nmsajkm9bsd6az0h1m1j7l81xf6-fwts-18.07.00...
/nix/store/r2nw1nmsajkm9bsd6az0h1m1j7l81xf6-fwts-18.07.00
```
