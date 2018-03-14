From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grib-api: 1.24.0 -> 1.26.0
Date: Wed, 14 Mar 2018 18:03:32 +0000
Message-ID: <36997.c373119599@nixpkgs.nixlore.dev>
In-Reply-To: <36997@nixpkgs.nixlore.dev>
References: <36997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36997#issuecomment-373119599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36997&attempt_id=7eb9d26f-f979-4be2-8ad8-40e51eadaee4)

Attempted: grib-api

Partial log (click to expand)
```
shrinking /nix/store/7371b0i6vd3ryh90kikrfcpa6am6ls8y-grib-api-1.26.0/bin/grib_convert
shrinking /nix/store/7371b0i6vd3ryh90kikrfcpa6am6ls8y-grib-api-1.26.0/bin/grib_copy
shrinking /nix/store/7371b0i6vd3ryh90kikrfcpa6am6ls8y-grib-api-1.26.0/lib/libgrib_api_f77.so
shrinking /nix/store/7371b0i6vd3ryh90kikrfcpa6am6ls8y-grib-api-1.26.0/lib/libgrib_api.so
shrinking /nix/store/7371b0i6vd3ryh90kikrfcpa6am6ls8y-grib-api-1.26.0/lib/libgrib_api_f90.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7371b0i6vd3ryh90kikrfcpa6am6ls8y-grib-api-1.26.0/lib  /nix/store/7371b0i6vd3ryh90kikrfcpa6am6ls8y-grib-api-1.26.0/bin
patching script interpreter paths in /nix/store/7371b0i6vd3ryh90kikrfcpa6am6ls8y-grib-api-1.26.0
/nix/store/7371b0i6vd3ryh90kikrfcpa6am6ls8y-grib-api-1.26.0/bin/grib1to2: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/7371b0i6vd3ryh90kikrfcpa6am6ls8y-grib-api-1.26.0...
```
