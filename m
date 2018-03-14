From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grib-api: 1.24.0 -> 1.26.0
Date: Wed, 14 Mar 2018 18:01:55 +0000
Message-ID: <36997.c373119031@nixpkgs.nixlore.dev>
In-Reply-To: <36997@nixpkgs.nixlore.dev>
References: <36997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36997#issuecomment-373119031
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36997&attempt_id=0622655d-1858-462d-a93b-1c629fd3e7aa)

Attempted: grib-api

Partial log (click to expand)
```
shrinking /nix/store/7nd3g8pqvna4waqrjik321lan0fimkfp-grib-api-1.26.0/bin/grib_keys
shrinking /nix/store/7nd3g8pqvna4waqrjik321lan0fimkfp-grib-api-1.26.0/lib/libgrib_api_f90.so
shrinking /nix/store/7nd3g8pqvna4waqrjik321lan0fimkfp-grib-api-1.26.0/lib/libgrib_api_f77.so
shrinking /nix/store/7nd3g8pqvna4waqrjik321lan0fimkfp-grib-api-1.26.0/lib/libgrib_api.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7nd3g8pqvna4waqrjik321lan0fimkfp-grib-api-1.26.0/lib  /nix/store/7nd3g8pqvna4waqrjik321lan0fimkfp-grib-api-1.26.0/bin
patching script interpreter paths in /nix/store/7nd3g8pqvna4waqrjik321lan0fimkfp-grib-api-1.26.0
/nix/store/7nd3g8pqvna4waqrjik321lan0fimkfp-grib-api-1.26.0/bin/grib1to2: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/7nd3g8pqvna4waqrjik321lan0fimkfp-grib-api-1.26.0...
/nix/store/7nd3g8pqvna4waqrjik321lan0fimkfp-grib-api-1.26.0
```
