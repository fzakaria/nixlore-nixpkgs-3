From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 2.2.3 -> 2.2.4
Date: Thu, 22 Mar 2018 16:58:43 +0000
Message-ID: <37630.c375380407@nixpkgs.nixlore.dev>
In-Reply-To: <37630@nixpkgs.nixlore.dev>
References: <37630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37630#issuecomment-375380407
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37630&attempt_id=f915873e-83cd-479e-9119-cb959e2557e9)

Attempted: gdal

Partial log (click to expand)
```
shrinking /nix/store/jdbh08lrbarwcp1j656y02qqjlcv28xf-gdal-2.2.4/lib/python2.7/site-packages/osgeo/_gdal_array.so
shrinking /nix/store/jdbh08lrbarwcp1j656y02qqjlcv28xf-gdal-2.2.4/lib/python2.7/site-packages/osgeo/_ogr.so
shrinking /nix/store/jdbh08lrbarwcp1j656y02qqjlcv28xf-gdal-2.2.4/lib/python2.7/site-packages/osgeo/_gnm.so
shrinking /nix/store/jdbh08lrbarwcp1j656y02qqjlcv28xf-gdal-2.2.4/lib/python2.7/site-packages/osgeo/_gdalconst.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jdbh08lrbarwcp1j656y02qqjlcv28xf-gdal-2.2.4/lib  /nix/store/jdbh08lrbarwcp1j656y02qqjlcv28xf-gdal-2.2.4/bin
patching script interpreter paths in /nix/store/jdbh08lrbarwcp1j656y02qqjlcv28xf-gdal-2.2.4
/nix/store/jdbh08lrbarwcp1j656y02qqjlcv28xf-gdal-2.2.4/bin/gdal-config: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/jdbh08lrbarwcp1j656y02qqjlcv28xf-gdal-2.2.4...
/nix/store/jdbh08lrbarwcp1j656y02qqjlcv28xf-gdal-2.2.4
```
