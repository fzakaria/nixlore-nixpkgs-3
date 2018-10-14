From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgis: 2.4.5 -> 2.5.0
Date: Sun, 14 Oct 2018 04:49:33 +0000
Message-ID: <48374.c429596473@nixpkgs.nixlore.dev>
In-Reply-To: <48374@nixpkgs.nixlore.dev>
References: <48374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48374#issuecomment-429596473
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48374&attempt_id=0a2ee2e2-a64d-4b64-a20a-66055f765f62)

Attempted: postgis

Partial log (click to expand)
```
shrinking /nix/store/h7d3dp2sni9d3rqx7x8wwb8i78lv41ic-postgis-2.5.0/lib/postgis-2.5.so
shrinking /nix/store/h7d3dp2sni9d3rqx7x8wwb8i78lv41ic-postgis-2.5.0/lib/postgis_topology-2.5.so
shrinking /nix/store/h7d3dp2sni9d3rqx7x8wwb8i78lv41ic-postgis-2.5.0/lib/rtpostgis-2.5.so
shrinking /nix/store/h7d3dp2sni9d3rqx7x8wwb8i78lv41ic-postgis-2.5.0/bin/pgsql2shp
shrinking /nix/store/h7d3dp2sni9d3rqx7x8wwb8i78lv41ic-postgis-2.5.0/bin/shp2pgsql
shrinking /nix/store/h7d3dp2sni9d3rqx7x8wwb8i78lv41ic-postgis-2.5.0/bin/raster2pgsql
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h7d3dp2sni9d3rqx7x8wwb8i78lv41ic-postgis-2.5.0/lib  /nix/store/h7d3dp2sni9d3rqx7x8wwb8i78lv41ic-postgis-2.5.0/bin
patching script interpreter paths in /nix/store/h7d3dp2sni9d3rqx7x8wwb8i78lv41ic-postgis-2.5.0
checking for references to /build in /nix/store/h7d3dp2sni9d3rqx7x8wwb8i78lv41ic-postgis-2.5.0...
```
