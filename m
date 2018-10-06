From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: add libxml2 to build
Date: Sat, 06 Oct 2018 17:35:46 +0000
Message-ID: <47972.c427592599@nixpkgs.nixlore.dev>
In-Reply-To: <47972@nixpkgs.nixlore.dev>
References: <47972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47972#issuecomment-427592599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47972&attempt_id=2385087e-1640-49bd-b6f0-570ae76a714c)

Attempted: gdal

Partial log (click to expand)
```
shrinking /nix/store/aryf33bg24vvzf0spvd14288wyzspwx6-gdal-2.3.2/lib/python2.7/site-packages/osgeo/_ogr.so
shrinking /nix/store/aryf33bg24vvzf0spvd14288wyzspwx6-gdal-2.3.2/lib/python2.7/site-packages/osgeo/_gnm.so
shrinking /nix/store/aryf33bg24vvzf0spvd14288wyzspwx6-gdal-2.3.2/lib/python2.7/site-packages/osgeo/_gdal_array.so
shrinking /nix/store/aryf33bg24vvzf0spvd14288wyzspwx6-gdal-2.3.2/lib/libgdal.so.20.4.2
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aryf33bg24vvzf0spvd14288wyzspwx6-gdal-2.3.2/lib  /nix/store/aryf33bg24vvzf0spvd14288wyzspwx6-gdal-2.3.2/bin
patching script interpreter paths in /nix/store/aryf33bg24vvzf0spvd14288wyzspwx6-gdal-2.3.2
/nix/store/aryf33bg24vvzf0spvd14288wyzspwx6-gdal-2.3.2/bin/gdal-config: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/aryf33bg24vvzf0spvd14288wyzspwx6-gdal-2.3.2...
/nix/store/aryf33bg24vvzf0spvd14288wyzspwx6-gdal-2.3.2
```
