From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Sickbeard/Sickgear/Sickrage: Init and module
Date: Sat, 29 Sep 2018 18:26:34 +0000
Message-ID: <46607.c425665958@nixpkgs.nixlore.dev>
In-Reply-To: <46607@nixpkgs.nixlore.dev>
References: <46607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46607#issuecomment-425665958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46607&attempt_id=805381ad-3d7d-40fd-a744-862c96f3057c)

Attempted: sickbeard, sickgear, sickrage

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/izrqznjjm8iylplb1d4qdbhv8l3gb8zn-sickrage-v2018.07.21-1
/nix/store/izrqznjjm8iylplb1d4qdbhv8l3gb8zn-sickrage-v2018.07.21-1/SickBeard.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/bp1c65zbbw6jfjws77pbgw48mjfmk9x3-python-2.7.15/bin/python2.7"
/nix/store/izrqznjjm8iylplb1d4qdbhv8l3gb8zn-sickrage-v2018.07.21-1/lib/rarfile/dumprar.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/bp1c65zbbw6jfjws77pbgw48mjfmk9x3-python-2.7.15/bin/python"
/nix/store/izrqznjjm8iylplb1d4qdbhv8l3gb8zn-sickrage-v2018.07.21-1/lib/pbr/tests/testpackage/setup.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/bp1c65zbbw6jfjws77pbgw48mjfmk9x3-python-2.7.15/bin/python"
/nix/store/izrqznjjm8iylplb1d4qdbhv8l3gb8zn-sickrage-v2018.07.21-1/lib/imdb/locale/rebuildmo.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/bp1c65zbbw6jfjws77pbgw48mjfmk9x3-python-2.7.15/bin/python"
/nix/store/izrqznjjm8iylplb1d4qdbhv8l3gb8zn-sickrage-v2018.07.21-1/lib/imdb/locale/generatepot.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/bp1c65zbbw6jfjws77pbgw48mjfmk9x3-python-2.7.15/bin/python"
checking for references to /build in /nix/store/izrqznjjm8iylplb1d4qdbhv8l3gb8zn-sickrage-v2018.07.21-1...
/nix/store/0gmsl7zgq8kckcvcnkpvhs0rsvf134i3-sickbeard-2016-03-21
/nix/store/6r7j25hqqx2425kdsgvk5p2cy2865bm3-sickgear-0.17.5
/nix/store/izrqznjjm8iylplb1d4qdbhv8l3gb8zn-sickrage-v2018.07.21-1
```
