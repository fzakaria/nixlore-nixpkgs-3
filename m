From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgis: 2.4.4 -> 2.4.5
Date: Thu, 20 Sep 2018 13:58:49 +0000
Message-ID: <46979.c423193683@nixpkgs.nixlore.dev>
In-Reply-To: <46979@nixpkgs.nixlore.dev>
References: <46979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46979#issuecomment-423193683
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46979&attempt_id=c4d81da9-3749-4f33-b313-c957de0b02ac)

Attempted: postgis

Partial log (click to expand)
```
shrinking /nix/store/zll9685m545xlcn7vhxmfkhdsk24jmfp-postgis-2.4.5/bin/shp2pgsql
shrinking /nix/store/zll9685m545xlcn7vhxmfkhdsk24jmfp-postgis-2.4.5/lib/liblwgeom-2.4.so.0.0.0
shrinking /nix/store/zll9685m545xlcn7vhxmfkhdsk24jmfp-postgis-2.4.5/lib/postgis_topology-2.4.so
shrinking /nix/store/zll9685m545xlcn7vhxmfkhdsk24jmfp-postgis-2.4.5/lib/rtpostgis-2.4.so
shrinking /nix/store/zll9685m545xlcn7vhxmfkhdsk24jmfp-postgis-2.4.5/lib/postgis-2.4.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zll9685m545xlcn7vhxmfkhdsk24jmfp-postgis-2.4.5/lib  /nix/store/zll9685m545xlcn7vhxmfkhdsk24jmfp-postgis-2.4.5/bin
patching script interpreter paths in /nix/store/zll9685m545xlcn7vhxmfkhdsk24jmfp-postgis-2.4.5
checking for references to /build in /nix/store/zll9685m545xlcn7vhxmfkhdsk24jmfp-postgis-2.4.5...
/nix/store/zll9685m545xlcn7vhxmfkhdsk24jmfp-postgis-2.4.5
```
