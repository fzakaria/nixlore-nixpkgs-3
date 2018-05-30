From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentsdb: 2.3.0 -> 2.3.1
Date: Wed, 30 May 2018 23:53:27 +0000
Message-ID: <41273.c393355852@nixpkgs.nixlore.dev>
In-Reply-To: <41273@nixpkgs.nixlore.dev>
References: <41273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41273#issuecomment-393355852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41273&attempt_id=ba8c1c18-1b75-4b48-9407-70e54a4cba08)

Attempted: opentsdb

Partial log (click to expand)
```
/nix/store/bzg1dfd5xpc3rqgi601a162vajil47r0-opentsdb-2.3.1/bin/.tsdb-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/bzg1dfd5xpc3rqgi601a162vajil47r0-opentsdb-2.3.1/share/opentsdb/tools/create_table.sh: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/bzg1dfd5xpc3rqgi601a162vajil47r0-opentsdb-2.3.1/share/opentsdb/tools/upgrade_1to2.sh: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/bzg1dfd5xpc3rqgi601a162vajil47r0-opentsdb-2.3.1/share/opentsdb/tools/check_tsd: interpreter directive changed from "/usr/bin/env python" to "/nix/store/xlc7ld1xd57ha3x9mbx11c84j290va0f-python-2.7.15/bin/python"
/nix/store/bzg1dfd5xpc3rqgi601a162vajil47r0-opentsdb-2.3.1/share/opentsdb/tools/clean_cache.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/bzg1dfd5xpc3rqgi601a162vajil47r0-opentsdb-2.3.1/share/opentsdb/tools/tsddrain.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/xlc7ld1xd57ha3x9mbx11c84j290va0f-python-2.7.15/bin/python"
/nix/store/bzg1dfd5xpc3rqgi601a162vajil47r0-opentsdb-2.3.1/share/opentsdb/bin/mygnuplot.sh: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/bzg1dfd5xpc3rqgi601a162vajil47r0-opentsdb-2.3.1/share/opentsdb/bin/tsdb: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/bzg1dfd5xpc3rqgi601a162vajil47r0-opentsdb-2.3.1/share/opentsdb/etc/init.d/opentsdb: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/bzg1dfd5xpc3rqgi601a162vajil47r0-opentsdb-2.3.1...
```
