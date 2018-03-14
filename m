From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grib-api: 1.24.0 -> 1.26.0
Date: Wed, 14 Mar 2018 18:00:40 +0000
Message-ID: <36997.c373118590@nixpkgs.nixlore.dev>
In-Reply-To: <36997@nixpkgs.nixlore.dev>
References: <36997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36997#issuecomment-373118590
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36997&attempt_id=77350016-905d-49c3-b541-d13a6b195987)

Attempted: grib-api

Partial log (click to expand)
```
-- Installing: /nix/store/jg721da4ah334yq3j3gqd6hb3mgcah1b-grib-api-1.26.0/share/grib_api/ifs_samples/grib1_mlgrib2_ieee64/sh_ml_grib2.tmpl
-- Installing: /nix/store/jg721da4ah334yq3j3gqd6hb3mgcah1b-grib-api-1.26.0/share/grib_api/ifs_samples/grib1_mlgrib2_ieee64/sh_pl_grib1.tmpl
-- Installing: /nix/store/jg721da4ah334yq3j3gqd6hb3mgcah1b-grib-api-1.26.0/share/grib_api/ifs_samples/grib1_mlgrib2_ieee64/sh_pl_grib2.tmpl
-- Installing: /nix/store/jg721da4ah334yq3j3gqd6hb3mgcah1b-grib-api-1.26.0/share/grib_api/ifs_samples/grib1_mlgrib2_ieee64/sh_sfc_grib1.tmpl
-- Installing: /nix/store/jg721da4ah334yq3j3gqd6hb3mgcah1b-grib-api-1.26.0/share/grib_api/ifs_samples/grib1_mlgrib2_ieee64/sh_sfc_grib2.tmpl
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jg721da4ah334yq3j3gqd6hb3mgcah1b-grib-api-1.26.0/lib  /nix/store/jg721da4ah334yq3j3gqd6hb3mgcah1b-grib-api-1.26.0/bin
patching script interpreter paths in /nix/store/jg721da4ah334yq3j3gqd6hb3mgcah1b-grib-api-1.26.0
/nix/store/jg721da4ah334yq3j3gqd6hb3mgcah1b-grib-api-1.26.0/bin/grib1to2: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
```
