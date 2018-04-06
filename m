From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysbench: 1.0.13 -> 1.0.14
Date: Fri, 06 Apr 2018 04:05:25 +0000
Message-ID: <38500.c379142443@nixpkgs.nixlore.dev>
In-Reply-To: <38500@nixpkgs.nixlore.dev>
References: <38500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38500#issuecomment-379142443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38500&attempt_id=840db04d-45dd-403f-8155-75f512642d48)

Attempted: sysbench

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d3633p13b97v5r5xswf85v9fxql1jv72-sysbench-1.0.14
shrinking /nix/store/d3633p13b97v5r5xswf85v9fxql1jv72-sysbench-1.0.14/bin/sysbench
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d3633p13b97v5r5xswf85v9fxql1jv72-sysbench-1.0.14/bin
patching script interpreter paths in /nix/store/d3633p13b97v5r5xswf85v9fxql1jv72-sysbench-1.0.14
/nix/store/d3633p13b97v5r5xswf85v9fxql1jv72-sysbench-1.0.14/share/sysbench/tests/test_run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/d3633p13b97v5r5xswf85v9fxql1jv72-sysbench-1.0.14...
```
