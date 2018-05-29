From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 2.18.17 -> 2.18.20
Date: Tue, 29 May 2018 23:54:25 +0000
Message-ID: <41195.c392985851@nixpkgs.nixlore.dev>
In-Reply-To: <41195@nixpkgs.nixlore.dev>
References: <41195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41195#issuecomment-392985851
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41195&attempt_id=0bb8c2ec-fdcc-4abd-aed4-8cea714ed7ba)

Attempted: qgis

Partial log (click to expand)
```
gzipping man pages under /nix/store/l7havnsfn6yk73sqhllvgzjakrx5q4ml-qgis-2.18.20/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l7havnsfn6yk73sqhllvgzjakrx5q4ml-qgis-2.18.20/lib  /nix/store/l7havnsfn6yk73sqhllvgzjakrx5q4ml-qgis-2.18.20/bin
patching script interpreter paths in /nix/store/l7havnsfn6yk73sqhllvgzjakrx5q4ml-qgis-2.18.20
/nix/store/l7havnsfn6yk73sqhllvgzjakrx5q4ml-qgis-2.18.20/share/qgis/grass/scripts/db.connect-login.pg.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/xlc7ld1xd57ha3x9mbx11c84j290va0f-python-2.7.15/bin/python"
/nix/store/l7havnsfn6yk73sqhllvgzjakrx5q4ml-qgis-2.18.20/share/qgis/grass/scripts/qgis.v.kernel.rast.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/xlc7ld1xd57ha3x9mbx11c84j290va0f-python-2.7.15/bin/python"
/nix/store/l7havnsfn6yk73sqhllvgzjakrx5q4ml-qgis-2.18.20/share/qgis/grass/scripts/qgis.v.upgrade.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/xlc7ld1xd57ha3x9mbx11c84j290va0f-python-2.7.15/bin/python"
/nix/store/l7havnsfn6yk73sqhllvgzjakrx5q4ml-qgis-2.18.20/share/qgis/grass/scripts/r.external.all.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/xlc7ld1xd57ha3x9mbx11c84j290va0f-python-2.7.15/bin/python"
/nix/store/l7havnsfn6yk73sqhllvgzjakrx5q4ml-qgis-2.18.20/share/qgis/grass/scripts/v.out.ogr.pg.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/xlc7ld1xd57ha3x9mbx11c84j290va0f-python-2.7.15/bin/python"
checking for references to /build in /nix/store/l7havnsfn6yk73sqhllvgzjakrx5q4ml-qgis-2.18.20...
```
