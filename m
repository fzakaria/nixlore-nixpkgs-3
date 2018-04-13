From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] QGIS and GRASS fixes
Date: Fri, 13 Apr 2018 22:09:28 +0000
Message-ID: <38916.c381272592@nixpkgs.nixlore.dev>
In-Reply-To: <38916@nixpkgs.nixlore.dev>
References: <38916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38916#issuecomment-381272592
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38916&attempt_id=bfd4325b-7c80-41df-8d94-3ca2d5aa9b03)

Attempted: grass, qgis

Partial log (click to expand)
```
gzipping man pages under /nix/store/ch0qnkc483v370r5djxg37nr88p6px0j-qgis-2.18.17/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ch0qnkc483v370r5djxg37nr88p6px0j-qgis-2.18.17/lib  /nix/store/ch0qnkc483v370r5djxg37nr88p6px0j-qgis-2.18.17/bin 
patching script interpreter paths in /nix/store/ch0qnkc483v370r5djxg37nr88p6px0j-qgis-2.18.17
/nix/store/ch0qnkc483v370r5djxg37nr88p6px0j-qgis-2.18.17/share/qgis/grass/scripts/db.connect-login.pg.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/ch0qnkc483v370r5djxg37nr88p6px0j-qgis-2.18.17/share/qgis/grass/scripts/qgis.v.kernel.rast.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/ch0qnkc483v370r5djxg37nr88p6px0j-qgis-2.18.17/share/qgis/grass/scripts/qgis.v.upgrade.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/ch0qnkc483v370r5djxg37nr88p6px0j-qgis-2.18.17/share/qgis/grass/scripts/r.external.all.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
/nix/store/ch0qnkc483v370r5djxg37nr88p6px0j-qgis-2.18.17/share/qgis/grass/scripts/v.out.ogr.pg.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python"
checking for references to /build in /nix/store/ch0qnkc483v370r5djxg37nr88p6px0j-qgis-2.18.17...
```
