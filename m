From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grib-api: 1.26.0 -> 1.26.1
Date: Tue, 24 Apr 2018 20:36:04 +0000
Message-ID: <39435.c384071234@nixpkgs.nixlore.dev>
In-Reply-To: <39435@nixpkgs.nixlore.dev>
References: <39435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39435#issuecomment-384071234
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39435&attempt_id=39d010d7-4f4e-48d7-9680-7494c77ad310)

Attempted: grib-api

Partial log (click to expand)
```
shrinking /nix/store/h5r4i9yjf66m0wwxs3mvr268k8ljcigp-grib-api-1.26.1/bin/grib_keys
shrinking /nix/store/h5r4i9yjf66m0wwxs3mvr268k8ljcigp-grib-api-1.26.1/lib/libgrib_api_f90.so
shrinking /nix/store/h5r4i9yjf66m0wwxs3mvr268k8ljcigp-grib-api-1.26.1/lib/libgrib_api_f77.so
shrinking /nix/store/h5r4i9yjf66m0wwxs3mvr268k8ljcigp-grib-api-1.26.1/lib/libgrib_api.so
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h5r4i9yjf66m0wwxs3mvr268k8ljcigp-grib-api-1.26.1/lib  /nix/store/h5r4i9yjf66m0wwxs3mvr268k8ljcigp-grib-api-1.26.1/bin
patching script interpreter paths in /nix/store/h5r4i9yjf66m0wwxs3mvr268k8ljcigp-grib-api-1.26.1
/nix/store/h5r4i9yjf66m0wwxs3mvr268k8ljcigp-grib-api-1.26.1/bin/grib1to2: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/h5r4i9yjf66m0wwxs3mvr268k8ljcigp-grib-api-1.26.1...
/nix/store/h5r4i9yjf66m0wwxs3mvr268k8ljcigp-grib-api-1.26.1
```
