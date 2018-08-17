From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eccodes: 2.8.0 -> 2.8.2
Date: Fri, 17 Aug 2018 12:21:10 +0000
Message-ID: <45251.c413848557@nixpkgs.nixlore.dev>
In-Reply-To: <45251@nixpkgs.nixlore.dev>
References: <45251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45251#issuecomment-413848557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45251&attempt_id=cec46a9a-98b7-4d3c-8724-bbf63ef8c42a)

Attempted: eccodes

Partial log (click to expand)
```
-- Installing: /nix/store/h2pbias1xc4p7r9497pzxrcahnws1myz-eccodes-2.8.2/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_ml_grib2.tmpl
-- Installing: /nix/store/h2pbias1xc4p7r9497pzxrcahnws1myz-eccodes-2.8.2/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_pl_grib1.tmpl
-- Installing: /nix/store/h2pbias1xc4p7r9497pzxrcahnws1myz-eccodes-2.8.2/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_pl_grib2.tmpl
-- Installing: /nix/store/h2pbias1xc4p7r9497pzxrcahnws1myz-eccodes-2.8.2/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_sfc_grib1.tmpl
-- Installing: /nix/store/h2pbias1xc4p7r9497pzxrcahnws1myz-eccodes-2.8.2/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_sfc_grib2.tmpl
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/h2pbias1xc4p7r9497pzxrcahnws1myz-eccodes-2.8.2/lib  /nix/store/h2pbias1xc4p7r9497pzxrcahnws1myz-eccodes-2.8.2/bin
patching script interpreter paths in /nix/store/h2pbias1xc4p7r9497pzxrcahnws1myz-eccodes-2.8.2
/nix/store/h2pbias1xc4p7r9497pzxrcahnws1myz-eccodes-2.8.2/bin/bufr_filter: interpreter directive changed from "/bin/sh" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh"
```
