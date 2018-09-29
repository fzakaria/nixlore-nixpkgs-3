From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Sickbeard/Sickgear/Sickrage: Init and module
Date: Sat, 29 Sep 2018 18:27:30 +0000
Message-ID: <46607.c425666008@nixpkgs.nixlore.dev>
In-Reply-To: <46607@nixpkgs.nixlore.dev>
References: <46607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46607#issuecomment-425666008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46607&attempt_id=36d0e324-4c6c-470d-a7ad-ee9144b8dee0)

Attempted: sickbeard, sickgear, sickrage

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/rffb9g22riqy4sm72v0c1zb4hgap4nsw-sickrage-v2018.07.21-1
/nix/store/rffb9g22riqy4sm72v0c1zb4hgap4nsw-sickrage-v2018.07.21-1/lib/pbr/tests/testpackage/setup.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/r5x2dq8ansjrlfcf37qd7x8lp6xwwvm4-python-2.7.15/bin/python"
/nix/store/rffb9g22riqy4sm72v0c1zb4hgap4nsw-sickrage-v2018.07.21-1/lib/rarfile/dumprar.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/r5x2dq8ansjrlfcf37qd7x8lp6xwwvm4-python-2.7.15/bin/python"
/nix/store/rffb9g22riqy4sm72v0c1zb4hgap4nsw-sickrage-v2018.07.21-1/lib/imdb/locale/rebuildmo.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/r5x2dq8ansjrlfcf37qd7x8lp6xwwvm4-python-2.7.15/bin/python"
/nix/store/rffb9g22riqy4sm72v0c1zb4hgap4nsw-sickrage-v2018.07.21-1/lib/imdb/locale/generatepot.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/r5x2dq8ansjrlfcf37qd7x8lp6xwwvm4-python-2.7.15/bin/python"
/nix/store/rffb9g22riqy4sm72v0c1zb4hgap4nsw-sickrage-v2018.07.21-1/SickBeard.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/r5x2dq8ansjrlfcf37qd7x8lp6xwwvm4-python-2.7.15/bin/python2.7"
checking for references to /build in /nix/store/rffb9g22riqy4sm72v0c1zb4hgap4nsw-sickrage-v2018.07.21-1...
/nix/store/i7wvyniv9vp8dkvxwnrp2zz8x98fnfnm-sickbeard-2016-03-21
/nix/store/dhz6fswkyh6w9h0wdwlbr02qrv0s3nqp-sickgear-0.17.5
/nix/store/rffb9g22riqy4sm72v0c1zb4hgap4nsw-sickrage-v2018.07.21-1
```
