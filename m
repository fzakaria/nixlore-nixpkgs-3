From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: Fix darwin build
Date: Mon, 04 Jun 2018 13:06:34 +0000
Message-ID: <41445.c394347710@nixpkgs.nixlore.dev>
In-Reply-To: <41445@nixpkgs.nixlore.dev>
References: <41445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41445#issuecomment-394347710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41445&attempt_id=74fd62a7-6b22-44b8-8637-90f44be0797a)

Attempted: gdal

Partial log (click to expand)
```
shrinking /nix/store/41i8b0jgnm1kb87v84x6yq5rz6vdxci8-gdal-2.3.0/lib/python2.7/site-packages/osgeo/_gdalconst.so
shrinking /nix/store/41i8b0jgnm1kb87v84x6yq5rz6vdxci8-gdal-2.3.0/lib/python2.7/site-packages/osgeo/_gdal.so
shrinking /nix/store/41i8b0jgnm1kb87v84x6yq5rz6vdxci8-gdal-2.3.0/lib/python2.7/site-packages/osgeo/_gdal_array.so
shrinking /nix/store/41i8b0jgnm1kb87v84x6yq5rz6vdxci8-gdal-2.3.0/lib/python2.7/site-packages/osgeo/_ogr.so
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/41i8b0jgnm1kb87v84x6yq5rz6vdxci8-gdal-2.3.0/lib  /nix/store/41i8b0jgnm1kb87v84x6yq5rz6vdxci8-gdal-2.3.0/bin
patching script interpreter paths in /nix/store/41i8b0jgnm1kb87v84x6yq5rz6vdxci8-gdal-2.3.0
/nix/store/41i8b0jgnm1kb87v84x6yq5rz6vdxci8-gdal-2.3.0/bin/gdal-config: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/41i8b0jgnm1kb87v84x6yq5rz6vdxci8-gdal-2.3.0...
/nix/store/41i8b0jgnm1kb87v84x6yq5rz6vdxci8-gdal-2.3.0
```
