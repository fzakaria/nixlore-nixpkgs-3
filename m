From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgis: get rid of composableDerivation
Date: Tue, 20 Feb 2018 21:28:47 +0000
Message-ID: <35243.c367126002@nixpkgs.nixlore.dev>
In-Reply-To: <35243@nixpkgs.nixlore.dev>
References: <35243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35243#issuecomment-367126002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35243&attempt_id=02ca5c05-1a38-4a9b-9663-512f8b4d8721)

Partial log (click to expand)
```
shrinking /nix/store/3jxdls03dzccl1l3q7gwnlw44gnkjxr6-postgis-2.4.0/lib/postgis-2.4.so
shrinking /nix/store/3jxdls03dzccl1l3q7gwnlw44gnkjxr6-postgis-2.4.0/lib/rtpostgis-2.4.so
shrinking /nix/store/3jxdls03dzccl1l3q7gwnlw44gnkjxr6-postgis-2.4.0/lib/postgis_topology-2.4.so
shrinking /nix/store/3jxdls03dzccl1l3q7gwnlw44gnkjxr6-postgis-2.4.0/bin/raster2pgsql
shrinking /nix/store/3jxdls03dzccl1l3q7gwnlw44gnkjxr6-postgis-2.4.0/bin/pgsql2shp
shrinking /nix/store/3jxdls03dzccl1l3q7gwnlw44gnkjxr6-postgis-2.4.0/bin/shp2pgsql
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3jxdls03dzccl1l3q7gwnlw44gnkjxr6-postgis-2.4.0/lib  /nix/store/3jxdls03dzccl1l3q7gwnlw44gnkjxr6-postgis-2.4.0/bin
patching script interpreter paths in /nix/store/3jxdls03dzccl1l3q7gwnlw44gnkjxr6-postgis-2.4.0
checking for references to /build in /nix/store/3jxdls03dzccl1l3q7gwnlw44gnkjxr6-postgis-2.4.0...
```
