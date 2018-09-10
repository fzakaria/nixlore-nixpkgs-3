From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sickrage: init at v2018.07.21-1
Date: Mon, 10 Sep 2018 20:01:41 +0000
Message-ID: <46214.c420041212@nixpkgs.nixlore.dev>
In-Reply-To: <46214@nixpkgs.nixlore.dev>
References: <46214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46214#issuecomment-420041212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46214&attempt_id=47233bc9-7322-41ce-9c7c-366248b953ea)

Attempted: sickrage

Partial log (click to expand)
```
/nix/store/b77va7q4sagdiygd6f4b0mrypw768564-sickrage-v2018.07.21-1/runscripts/init.freebsd: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/b77va7q4sagdiygd6f4b0mrypw768564-sickrage-v2018.07.21-1/runscripts/init.fedora: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/b77va7q4sagdiygd6f4b0mrypw768564-sickrage-v2018.07.21-1/runscripts/init.debian: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/b77va7q4sagdiygd6f4b0mrypw768564-sickrage-v2018.07.21-1/lib/rarfile/dumprar.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/imv54r70hay2sjrbjiw9l5hhmq3zdkkx-python-2.7.15/bin/python"
/nix/store/b77va7q4sagdiygd6f4b0mrypw768564-sickrage-v2018.07.21-1/lib/pbr/tests/testpackage/setup.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/imv54r70hay2sjrbjiw9l5hhmq3zdkkx-python-2.7.15/bin/python"
/nix/store/b77va7q4sagdiygd6f4b0mrypw768564-sickrage-v2018.07.21-1/lib/imdb/locale/rebuildmo.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/imv54r70hay2sjrbjiw9l5hhmq3zdkkx-python-2.7.15/bin/python"
/nix/store/b77va7q4sagdiygd6f4b0mrypw768564-sickrage-v2018.07.21-1/lib/imdb/locale/generatepot.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/imv54r70hay2sjrbjiw9l5hhmq3zdkkx-python-2.7.15/bin/python"
/nix/store/b77va7q4sagdiygd6f4b0mrypw768564-sickrage-v2018.07.21-1/SickBeard.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/imv54r70hay2sjrbjiw9l5hhmq3zdkkx-python-2.7.15/bin/python2.7"
checking for references to /build in /nix/store/b77va7q4sagdiygd6f4b0mrypw768564-sickrage-v2018.07.21-1...
/nix/store/b77va7q4sagdiygd6f4b0mrypw768564-sickrage-v2018.07.21-1
```
