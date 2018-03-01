From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readosm: 1.0.0b -> 1.1.0
Date: Thu, 01 Mar 2018 14:57:59 +0000
Message-ID: <35993.c369617923@nixpkgs.nixlore.dev>
In-Reply-To: <35993@nixpkgs.nixlore.dev>
References: <35993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35993#issuecomment-369617923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35993&attempt_id=fc4a5153-a392-4e81-9006-30b753aa49d5)

Partial log (click to expand)
```
shrinking /nix/store/xbfsbj29m1b0ydps7f87dwgywa53hbfq-spatialite-tools-4.1.1/bin/spatialite_osm_net
shrinking /nix/store/xbfsbj29m1b0ydps7f87dwgywa53hbfq-spatialite-tools-4.1.1/bin/spatialite_osm_map
shrinking /nix/store/xbfsbj29m1b0ydps7f87dwgywa53hbfq-spatialite-tools-4.1.1/bin/exif_loader
shrinking /nix/store/xbfsbj29m1b0ydps7f87dwgywa53hbfq-spatialite-tools-4.1.1/bin/shp_doctor
shrinking /nix/store/xbfsbj29m1b0ydps7f87dwgywa53hbfq-spatialite-tools-4.1.1/bin/spatialite_osm_raw
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xbfsbj29m1b0ydps7f87dwgywa53hbfq-spatialite-tools-4.1.1/bin 
patching script interpreter paths in /nix/store/xbfsbj29m1b0ydps7f87dwgywa53hbfq-spatialite-tools-4.1.1
checking for references to /tmp/nix-build-spatialite-tools-4.1.1.drv-0 in /nix/store/xbfsbj29m1b0ydps7f87dwgywa53hbfq-spatialite-tools-4.1.1...
/nix/store/xbfsbj29m1b0ydps7f87dwgywa53hbfq-spatialite-tools-4.1.1
```
