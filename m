From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eccodes: 2.8.2 -> 2.9.0
Date: Thu, 11 Oct 2018 18:23:59 +0000
Message-ID: <47822.c429066844@nixpkgs.nixlore.dev>
In-Reply-To: <47822@nixpkgs.nixlore.dev>
References: <47822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47822#issuecomment-429066844
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47822&attempt_id=0f951188-efa5-43b4-8d78-91ffe8b31448)

Attempted: eccodes

Partial log (click to expand)
```
-- Installing: /nix/store/zfcm9i93z551fa3yxqa3fk9nnnlflqpn-eccodes-2.9.0/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_ml_grib2.tmpl
-- Installing: /nix/store/zfcm9i93z551fa3yxqa3fk9nnnlflqpn-eccodes-2.9.0/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_pl_grib1.tmpl
-- Installing: /nix/store/zfcm9i93z551fa3yxqa3fk9nnnlflqpn-eccodes-2.9.0/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_pl_grib2.tmpl
-- Installing: /nix/store/zfcm9i93z551fa3yxqa3fk9nnnlflqpn-eccodes-2.9.0/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_sfc_grib1.tmpl
-- Installing: /nix/store/zfcm9i93z551fa3yxqa3fk9nnnlflqpn-eccodes-2.9.0/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_sfc_grib2.tmpl
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zfcm9i93z551fa3yxqa3fk9nnnlflqpn-eccodes-2.9.0/lib  /nix/store/zfcm9i93z551fa3yxqa3fk9nnnlflqpn-eccodes-2.9.0/bin
patching script interpreter paths in /nix/store/zfcm9i93z551fa3yxqa3fk9nnnlflqpn-eccodes-2.9.0
/nix/store/zfcm9i93z551fa3yxqa3fk9nnnlflqpn-eccodes-2.9.0/bin/bufr_filter: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
```
