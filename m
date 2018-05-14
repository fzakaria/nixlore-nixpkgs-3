From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 2.2.4 -> 2.3.0
Date: Mon, 14 May 2018 11:19:09 +0000
Message-ID: <40493.c388782683@nixpkgs.nixlore.dev>
In-Reply-To: <40493@nixpkgs.nixlore.dev>
References: <40493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40493#issuecomment-388782683
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40493&attempt_id=a9091cea-ddd3-4eb6-930d-2b556a8ef2bb)

Attempted: gdal

Partial log (click to expand)
```
shrinking /nix/store/6zxb4kpk3mk347ypcxdc2dymq9gl37w7-gdal-2.3.0/lib/python2.7/site-packages/osgeo/_gdalconst.so
shrinking /nix/store/6zxb4kpk3mk347ypcxdc2dymq9gl37w7-gdal-2.3.0/lib/python2.7/site-packages/osgeo/_gdal.so
shrinking /nix/store/6zxb4kpk3mk347ypcxdc2dymq9gl37w7-gdal-2.3.0/lib/python2.7/site-packages/osgeo/_gdal_array.so
shrinking /nix/store/6zxb4kpk3mk347ypcxdc2dymq9gl37w7-gdal-2.3.0/lib/python2.7/site-packages/osgeo/_ogr.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6zxb4kpk3mk347ypcxdc2dymq9gl37w7-gdal-2.3.0/lib  /nix/store/6zxb4kpk3mk347ypcxdc2dymq9gl37w7-gdal-2.3.0/bin
patching script interpreter paths in /nix/store/6zxb4kpk3mk347ypcxdc2dymq9gl37w7-gdal-2.3.0
/nix/store/6zxb4kpk3mk347ypcxdc2dymq9gl37w7-gdal-2.3.0/bin/gdal-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/6zxb4kpk3mk347ypcxdc2dymq9gl37w7-gdal-2.3.0...
/nix/store/6zxb4kpk3mk347ypcxdc2dymq9gl37w7-gdal-2.3.0
```
