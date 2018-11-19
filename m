From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eccodes: 2.9.0 -> 2.9.2
Date: Mon, 19 Nov 2018 22:45:50 +0000
Message-ID: <50798.c440069668@nixpkgs.nixlore.dev>
In-Reply-To: <50798@nixpkgs.nixlore.dev>
References: <50798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50798#issuecomment-440069668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50798&attempt_id=d5215db1-c8e7-40bb-b4e7-43836369b4cc)

Attempted: eccodes

Partial log (click to expand)
```
-- Installing: /nix/store/40r0c8hwxh9dv9jzv0hm958nd95jnk2h-eccodes-2.9.2/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_ml_grib2.tmpl
-- Installing: /nix/store/40r0c8hwxh9dv9jzv0hm958nd95jnk2h-eccodes-2.9.2/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_pl_grib1.tmpl
-- Installing: /nix/store/40r0c8hwxh9dv9jzv0hm958nd95jnk2h-eccodes-2.9.2/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_pl_grib2.tmpl
-- Installing: /nix/store/40r0c8hwxh9dv9jzv0hm958nd95jnk2h-eccodes-2.9.2/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_sfc_grib1.tmpl
-- Installing: /nix/store/40r0c8hwxh9dv9jzv0hm958nd95jnk2h-eccodes-2.9.2/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_sfc_grib2.tmpl
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/40r0c8hwxh9dv9jzv0hm958nd95jnk2h-eccodes-2.9.2/lib  /nix/store/40r0c8hwxh9dv9jzv0hm958nd95jnk2h-eccodes-2.9.2/bin
patching script interpreter paths in /nix/store/40r0c8hwxh9dv9jzv0hm958nd95jnk2h-eccodes-2.9.2
/nix/store/40r0c8hwxh9dv9jzv0hm958nd95jnk2h-eccodes-2.9.2/bin/bufr_filter: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
```
