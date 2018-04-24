From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eccodes: 2.7.0 -> 2.7.3
Date: Tue, 24 Apr 2018 22:30:25 +0000
Message-ID: <39444.c384100439@nixpkgs.nixlore.dev>
In-Reply-To: <39444@nixpkgs.nixlore.dev>
References: <39444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39444#issuecomment-384100439
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39444&attempt_id=74afa239-ad61-43b1-a44c-c601111dc792)

Attempted: eccodes

Partial log (click to expand)
```
-- Installing: /nix/store/6qwanksnawx38makzq8m3j9dsisvdvqz-eccodes-2.7.3/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_pl_grib1.tmpl
-- Installing: /nix/store/6qwanksnawx38makzq8m3j9dsisvdvqz-eccodes-2.7.3/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_pl_grib2.tmpl
-- Installing: /nix/store/6qwanksnawx38makzq8m3j9dsisvdvqz-eccodes-2.7.3/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_sfc_grib1.tmpl
-- Installing: /nix/store/6qwanksnawx38makzq8m3j9dsisvdvqz-eccodes-2.7.3/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_sfc_grib2.tmpl
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6qwanksnawx38makzq8m3j9dsisvdvqz-eccodes-2.7.3/lib  /nix/store/6qwanksnawx38makzq8m3j9dsisvdvqz-eccodes-2.7.3/bin
patching script interpreter paths in /nix/store/6qwanksnawx38makzq8m3j9dsisvdvqz-eccodes-2.7.3
/nix/store/6qwanksnawx38makzq8m3j9dsisvdvqz-eccodes-2.7.3/bin/bufr_filter: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/6qwanksnawx38makzq8m3j9dsisvdvqz-eccodes-2.7.3
```
