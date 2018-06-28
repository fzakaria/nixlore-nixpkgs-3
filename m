From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eccodes: 2.7.3 -> 2.8.0
Date: Thu, 28 Jun 2018 06:29:46 +0000
Message-ID: <42713.c400926768@nixpkgs.nixlore.dev>
In-Reply-To: <42713@nixpkgs.nixlore.dev>
References: <42713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42713#issuecomment-400926768
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42713&attempt_id=006692b0-9f41-40af-b086-f66b973e7cfe)

Attempted: eccodes

Partial log (click to expand)
```
-- Installing: /nix/store/4q2v61l21jkxn1mcv28vih1h491ay21i-eccodes-2.8.0/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_ml_grib2.tmpl
-- Installing: /nix/store/4q2v61l21jkxn1mcv28vih1h491ay21i-eccodes-2.8.0/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_pl_grib1.tmpl
-- Installing: /nix/store/4q2v61l21jkxn1mcv28vih1h491ay21i-eccodes-2.8.0/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_pl_grib2.tmpl
-- Installing: /nix/store/4q2v61l21jkxn1mcv28vih1h491ay21i-eccodes-2.8.0/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_sfc_grib1.tmpl
-- Installing: /nix/store/4q2v61l21jkxn1mcv28vih1h491ay21i-eccodes-2.8.0/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_sfc_grib2.tmpl
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4q2v61l21jkxn1mcv28vih1h491ay21i-eccodes-2.8.0/lib  /nix/store/4q2v61l21jkxn1mcv28vih1h491ay21i-eccodes-2.8.0/bin
patching script interpreter paths in /nix/store/4q2v61l21jkxn1mcv28vih1h491ay21i-eccodes-2.8.0
/nix/store/4q2v61l21jkxn1mcv28vih1h491ay21i-eccodes-2.8.0/bin/bufr_filter: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
```
