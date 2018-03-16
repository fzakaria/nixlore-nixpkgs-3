From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eccodes: 2.6.0 -> 2.7.0
Date: Fri, 16 Mar 2018 14:55:31 +0000
Message-ID: <37176.c373738562@nixpkgs.nixlore.dev>
In-Reply-To: <37176@nixpkgs.nixlore.dev>
References: <37176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37176#issuecomment-373738562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37176&attempt_id=7e2a5aab-2a70-415b-8c81-b0c20fb05bcb)

Attempted: eccodes

Partial log (click to expand)
```
-- Installing: /nix/store/1000x355yn3c6wrl23y3r8raw30d61h5-eccodes-2.7.0/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_ml_grib2.tmpl
-- Installing: /nix/store/1000x355yn3c6wrl23y3r8raw30d61h5-eccodes-2.7.0/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_pl_grib1.tmpl
-- Installing: /nix/store/1000x355yn3c6wrl23y3r8raw30d61h5-eccodes-2.7.0/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_pl_grib2.tmpl
-- Installing: /nix/store/1000x355yn3c6wrl23y3r8raw30d61h5-eccodes-2.7.0/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_sfc_grib1.tmpl
-- Installing: /nix/store/1000x355yn3c6wrl23y3r8raw30d61h5-eccodes-2.7.0/share/eccodes/ifs_samples/grib1_mlgrib2_ieee64/sh_sfc_grib2.tmpl
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1000x355yn3c6wrl23y3r8raw30d61h5-eccodes-2.7.0/lib  /nix/store/1000x355yn3c6wrl23y3r8raw30d61h5-eccodes-2.7.0/bin
patching script interpreter paths in /nix/store/1000x355yn3c6wrl23y3r8raw30d61h5-eccodes-2.7.0
/nix/store/1000x355yn3c6wrl23y3r8raw30d61h5-eccodes-2.7.0/bin/bufr_filter: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
```
