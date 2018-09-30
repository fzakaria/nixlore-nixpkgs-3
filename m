From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 2.3.1 -> 2.3.2
Date: Sun, 30 Sep 2018 20:28:34 +0000
Message-ID: <47565.c425749485@nixpkgs.nixlore.dev>
In-Reply-To: <47565@nixpkgs.nixlore.dev>
References: <47565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47565#issuecomment-425749485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47565&attempt_id=4f90a923-7268-426b-a856-18c960b1adc2)

Attempted: gdal

Partial log (click to expand)
```
shrinking /nix/store/5lri69jwyv8g1bb6drsayw2vcj0na5ih-gdal-2.3.2/lib/python2.7/site-packages/osgeo/_ogr.so
shrinking /nix/store/5lri69jwyv8g1bb6drsayw2vcj0na5ih-gdal-2.3.2/lib/python2.7/site-packages/osgeo/_gnm.so
shrinking /nix/store/5lri69jwyv8g1bb6drsayw2vcj0na5ih-gdal-2.3.2/lib/python2.7/site-packages/osgeo/_gdal_array.so
shrinking /nix/store/5lri69jwyv8g1bb6drsayw2vcj0na5ih-gdal-2.3.2/lib/libgdal.so.20.4.2
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5lri69jwyv8g1bb6drsayw2vcj0na5ih-gdal-2.3.2/lib  /nix/store/5lri69jwyv8g1bb6drsayw2vcj0na5ih-gdal-2.3.2/bin
patching script interpreter paths in /nix/store/5lri69jwyv8g1bb6drsayw2vcj0na5ih-gdal-2.3.2
/nix/store/5lri69jwyv8g1bb6drsayw2vcj0na5ih-gdal-2.3.2/bin/gdal-config: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/5lri69jwyv8g1bb6drsayw2vcj0na5ih-gdal-2.3.2...
/nix/store/5lri69jwyv8g1bb6drsayw2vcj0na5ih-gdal-2.3.2
```
