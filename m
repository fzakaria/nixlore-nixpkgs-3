From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Sickbeard/Sickgear/Sickrage: Init and module
Date: Sat, 29 Sep 2018 18:26:45 +0000
Message-ID: <46607.c425665971@nixpkgs.nixlore.dev>
In-Reply-To: <46607@nixpkgs.nixlore.dev>
References: <46607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46607#issuecomment-425665971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46607&attempt_id=4e7e256d-774c-4039-ad7c-c9ee0f3e01bd)

Attempted: sickbeard, sickgear, sickrage

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/jab2gic73hlllka71b37r9cqazfp47z5-sickrage-v2018.07.21-1/lib  /nix/store/jab2gic73hlllka71b37r9cqazfp47z5-sickrage-v2018.07.21-1/bin
patching script interpreter paths in /nix/store/jab2gic73hlllka71b37r9cqazfp47z5-sickrage-v2018.07.21-1
/nix/store/jab2gic73hlllka71b37r9cqazfp47z5-sickrage-v2018.07.21-1/lib/imdb/locale/generatepot.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/n1l7rs42a8idw195kqsw0slsg1pbmh17-python-2.7.15/bin/python"
/nix/store/jab2gic73hlllka71b37r9cqazfp47z5-sickrage-v2018.07.21-1/lib/imdb/locale/rebuildmo.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/n1l7rs42a8idw195kqsw0slsg1pbmh17-python-2.7.15/bin/python"
/nix/store/jab2gic73hlllka71b37r9cqazfp47z5-sickrage-v2018.07.21-1/lib/pbr/tests/testpackage/setup.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/n1l7rs42a8idw195kqsw0slsg1pbmh17-python-2.7.15/bin/python"
/nix/store/jab2gic73hlllka71b37r9cqazfp47z5-sickrage-v2018.07.21-1/lib/rarfile/dumprar.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/n1l7rs42a8idw195kqsw0slsg1pbmh17-python-2.7.15/bin/python"
/nix/store/jab2gic73hlllka71b37r9cqazfp47z5-sickrage-v2018.07.21-1/SickBeard.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/n1l7rs42a8idw195kqsw0slsg1pbmh17-python-2.7.15/bin/python2.7"
/nix/store/p5k8lvkiag4jmr23z03d8hhc0g7305y2-sickbeard-2016-03-21
/nix/store/1p62mr4rm5pgbaa0lvkzmn3yrqrq2w16-sickgear-0.17.5
/nix/store/jab2gic73hlllka71b37r9cqazfp47z5-sickrage-v2018.07.21-1
```
