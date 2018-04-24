From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grib-api: 1.26.0 -> 1.26.1
Date: Tue, 24 Apr 2018 20:34:54 +0000
Message-ID: <39435.c384070918@nixpkgs.nixlore.dev>
In-Reply-To: <39435@nixpkgs.nixlore.dev>
References: <39435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39435#issuecomment-384070918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39435&attempt_id=168957f1-72fb-4b3f-bcae-22f57176c7b5)

Attempted: grib-api

Partial log (click to expand)
```
-- Installing: /nix/store/rsa0mvib3gynqlxwd07w7fgnlq1bhmy6-grib-api-1.26.1/share/grib_api/ifs_samples/grib1_mlgrib2_ieee64/sh_ml_grib2.tmpl
-- Installing: /nix/store/rsa0mvib3gynqlxwd07w7fgnlq1bhmy6-grib-api-1.26.1/share/grib_api/ifs_samples/grib1_mlgrib2_ieee64/sh_pl_grib1.tmpl
-- Installing: /nix/store/rsa0mvib3gynqlxwd07w7fgnlq1bhmy6-grib-api-1.26.1/share/grib_api/ifs_samples/grib1_mlgrib2_ieee64/sh_pl_grib2.tmpl
-- Installing: /nix/store/rsa0mvib3gynqlxwd07w7fgnlq1bhmy6-grib-api-1.26.1/share/grib_api/ifs_samples/grib1_mlgrib2_ieee64/sh_sfc_grib1.tmpl
-- Installing: /nix/store/rsa0mvib3gynqlxwd07w7fgnlq1bhmy6-grib-api-1.26.1/share/grib_api/ifs_samples/grib1_mlgrib2_ieee64/sh_sfc_grib2.tmpl
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rsa0mvib3gynqlxwd07w7fgnlq1bhmy6-grib-api-1.26.1/lib  /nix/store/rsa0mvib3gynqlxwd07w7fgnlq1bhmy6-grib-api-1.26.1/bin
patching script interpreter paths in /nix/store/rsa0mvib3gynqlxwd07w7fgnlq1bhmy6-grib-api-1.26.1
/nix/store/rsa0mvib3gynqlxwd07w7fgnlq1bhmy6-grib-api-1.26.1/bin/grib1to2: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
```
