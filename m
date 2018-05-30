From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgis: 2.4.3 -> 2.4.4
Date: Wed, 30 May 2018 23:41:42 +0000
Message-ID: <41278.c393353879@nixpkgs.nixlore.dev>
In-Reply-To: <41278@nixpkgs.nixlore.dev>
References: <41278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41278#issuecomment-393353879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41278&attempt_id=ce84ba99-a422-4642-8b15-fd0a394367ff)

Attempted: postgis

Partial log (click to expand)
```
shrinking /nix/store/v5w2rsxirpq94shi13050q19i0s56776-postgis-2.4.4/bin/pgsql2shp
shrinking /nix/store/v5w2rsxirpq94shi13050q19i0s56776-postgis-2.4.4/bin/shp2pgsql
shrinking /nix/store/v5w2rsxirpq94shi13050q19i0s56776-postgis-2.4.4/lib/liblwgeom-2.4.so.0.0.0
shrinking /nix/store/v5w2rsxirpq94shi13050q19i0s56776-postgis-2.4.4/lib/postgis-2.4.so
shrinking /nix/store/v5w2rsxirpq94shi13050q19i0s56776-postgis-2.4.4/lib/rtpostgis-2.4.so
shrinking /nix/store/v5w2rsxirpq94shi13050q19i0s56776-postgis-2.4.4/lib/postgis_topology-2.4.so
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v5w2rsxirpq94shi13050q19i0s56776-postgis-2.4.4/lib  /nix/store/v5w2rsxirpq94shi13050q19i0s56776-postgis-2.4.4/bin
patching script interpreter paths in /nix/store/v5w2rsxirpq94shi13050q19i0s56776-postgis-2.4.4
checking for references to /build in /nix/store/v5w2rsxirpq94shi13050q19i0s56776-postgis-2.4.4...
```
