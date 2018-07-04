From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grib-api: 1.26.1 -> 1.27.0
Date: Wed, 04 Jul 2018 08:14:56 +0000
Message-ID: <43006.c402401000@nixpkgs.nixlore.dev>
In-Reply-To: <43006@nixpkgs.nixlore.dev>
References: <43006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43006#issuecomment-402401000
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43006&attempt_id=652fccd7-32f6-4a16-85a1-72a22864b15f)

Attempted: grib-api

Partial log (click to expand)
```
-- Installing: /nix/store/qin13qmhgsw5kiqynf7zvih3gfhp128x-grib-api-1.27.0/share/grib_api/ifs_samples/grib1_mlgrib2_ieee64/sh_ml_grib2.tmpl
-- Installing: /nix/store/qin13qmhgsw5kiqynf7zvih3gfhp128x-grib-api-1.27.0/share/grib_api/ifs_samples/grib1_mlgrib2_ieee64/sh_pl_grib1.tmpl
-- Installing: /nix/store/qin13qmhgsw5kiqynf7zvih3gfhp128x-grib-api-1.27.0/share/grib_api/ifs_samples/grib1_mlgrib2_ieee64/sh_pl_grib2.tmpl
-- Installing: /nix/store/qin13qmhgsw5kiqynf7zvih3gfhp128x-grib-api-1.27.0/share/grib_api/ifs_samples/grib1_mlgrib2_ieee64/sh_sfc_grib1.tmpl
-- Installing: /nix/store/qin13qmhgsw5kiqynf7zvih3gfhp128x-grib-api-1.27.0/share/grib_api/ifs_samples/grib1_mlgrib2_ieee64/sh_sfc_grib2.tmpl
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qin13qmhgsw5kiqynf7zvih3gfhp128x-grib-api-1.27.0/lib  /nix/store/qin13qmhgsw5kiqynf7zvih3gfhp128x-grib-api-1.27.0/bin
patching script interpreter paths in /nix/store/qin13qmhgsw5kiqynf7zvih3gfhp128x-grib-api-1.27.0
/nix/store/qin13qmhgsw5kiqynf7zvih3gfhp128x-grib-api-1.27.0/bin/grib1to2: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
```
