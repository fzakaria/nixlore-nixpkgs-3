From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgis: 2.4.5 -> 2.5.0
Date: Sun, 14 Oct 2018 04:50:31 +0000
Message-ID: <48374.c429596510@nixpkgs.nixlore.dev>
In-Reply-To: <48374@nixpkgs.nixlore.dev>
References: <48374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48374#issuecomment-429596510
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48374&attempt_id=9be4de0e-9891-482d-8739-4069f3a6e99c)

Attempted: postgis

Partial log (click to expand)
```
shrinking /nix/store/j0i8g1f5i4wgj12z77qmr0jyqi3qkw7k-postgis-2.5.0/lib/postgis-2.5.so
shrinking /nix/store/j0i8g1f5i4wgj12z77qmr0jyqi3qkw7k-postgis-2.5.0/lib/liblwgeom-2.5.so.0.0.0
shrinking /nix/store/j0i8g1f5i4wgj12z77qmr0jyqi3qkw7k-postgis-2.5.0/bin/shp2pgsql
shrinking /nix/store/j0i8g1f5i4wgj12z77qmr0jyqi3qkw7k-postgis-2.5.0/bin/pgsql2shp
shrinking /nix/store/j0i8g1f5i4wgj12z77qmr0jyqi3qkw7k-postgis-2.5.0/bin/raster2pgsql
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j0i8g1f5i4wgj12z77qmr0jyqi3qkw7k-postgis-2.5.0/lib  /nix/store/j0i8g1f5i4wgj12z77qmr0jyqi3qkw7k-postgis-2.5.0/bin
patching script interpreter paths in /nix/store/j0i8g1f5i4wgj12z77qmr0jyqi3qkw7k-postgis-2.5.0
checking for references to /build in /nix/store/j0i8g1f5i4wgj12z77qmr0jyqi3qkw7k-postgis-2.5.0...
/nix/store/j0i8g1f5i4wgj12z77qmr0jyqi3qkw7k-postgis-2.5.0
```
