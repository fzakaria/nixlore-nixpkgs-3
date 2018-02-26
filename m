From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eccodes: 2.5.0 -> 2.6.0
Date: Mon, 26 Feb 2018 04:50:07 +0000
Message-ID: <35625.c368389452@nixpkgs.nixlore.dev>
In-Reply-To: <35625@nixpkgs.nixlore.dev>
References: <35625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35625#issuecomment-368389452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35625&attempt_id=5e3c63db-4e8f-4a9b-a486-10530813c4aa)

Partial log (click to expand)
```
-- Installing: /nix/store/q56p8j89xx2isj6yxmrq06v7lvp0zwkc-eccodes-2.6.0/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_pl_grib1.tmpl
-- Installing: /nix/store/q56p8j89xx2isj6yxmrq06v7lvp0zwkc-eccodes-2.6.0/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_pl_grib2.tmpl
-- Installing: /nix/store/q56p8j89xx2isj6yxmrq06v7lvp0zwkc-eccodes-2.6.0/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_sfc_grib1.tmpl
-- Installing: /nix/store/q56p8j89xx2isj6yxmrq06v7lvp0zwkc-eccodes-2.6.0/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_sfc_grib2.tmpl
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/q56p8j89xx2isj6yxmrq06v7lvp0zwkc-eccodes-2.6.0/lib  /nix/store/q56p8j89xx2isj6yxmrq06v7lvp0zwkc-eccodes-2.6.0/bin
patching script interpreter paths in /nix/store/q56p8j89xx2isj6yxmrq06v7lvp0zwkc-eccodes-2.6.0
/nix/store/q56p8j89xx2isj6yxmrq06v7lvp0zwkc-eccodes-2.6.0/bin/bufr_filter: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/q56p8j89xx2isj6yxmrq06v7lvp0zwkc-eccodes-2.6.0
```
