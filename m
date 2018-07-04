From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grib-api: 1.26.1 -> 1.27.0
Date: Wed, 04 Jul 2018 08:15:06 +0000
Message-ID: <43006.c402401039@nixpkgs.nixlore.dev>
In-Reply-To: <43006@nixpkgs.nixlore.dev>
References: <43006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43006#issuecomment-402401039
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43006&attempt_id=76b857c7-f580-4ba2-b8da-229dd24d4f0d)

Attempted: grib-api

Partial log (click to expand)
```
shrinking /nix/store/xfr7aqpxg2ggkvmc5frp23ck4c4ap62b-grib-api-1.27.0/bin/grib_keys
shrinking /nix/store/xfr7aqpxg2ggkvmc5frp23ck4c4ap62b-grib-api-1.27.0/lib/libgrib_api_f90.so
shrinking /nix/store/xfr7aqpxg2ggkvmc5frp23ck4c4ap62b-grib-api-1.27.0/lib/libgrib_api_f77.so
shrinking /nix/store/xfr7aqpxg2ggkvmc5frp23ck4c4ap62b-grib-api-1.27.0/lib/libgrib_api.so
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xfr7aqpxg2ggkvmc5frp23ck4c4ap62b-grib-api-1.27.0/lib  /nix/store/xfr7aqpxg2ggkvmc5frp23ck4c4ap62b-grib-api-1.27.0/bin
patching script interpreter paths in /nix/store/xfr7aqpxg2ggkvmc5frp23ck4c4ap62b-grib-api-1.27.0
/nix/store/xfr7aqpxg2ggkvmc5frp23ck4c4ap62b-grib-api-1.27.0/bin/grib1to2: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/xfr7aqpxg2ggkvmc5frp23ck4c4ap62b-grib-api-1.27.0...
/nix/store/xfr7aqpxg2ggkvmc5frp23ck4c4ap62b-grib-api-1.27.0
```
