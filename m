From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysbench: 1.0.13 -> 1.0.14
Date: Fri, 06 Apr 2018 04:08:43 +0000
Message-ID: <38500.c379142778@nixpkgs.nixlore.dev>
In-Reply-To: <38500@nixpkgs.nixlore.dev>
References: <38500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38500#issuecomment-379142778
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38500&attempt_id=72b03c5c-86ce-47ba-af1c-006e54e53f6f)

Attempted: sysbench

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5i35cvxfgl9lqws13p89bra9ssj98r30-sysbench-1.0.14
shrinking /nix/store/5i35cvxfgl9lqws13p89bra9ssj98r30-sysbench-1.0.14/bin/sysbench
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5i35cvxfgl9lqws13p89bra9ssj98r30-sysbench-1.0.14/bin
patching script interpreter paths in /nix/store/5i35cvxfgl9lqws13p89bra9ssj98r30-sysbench-1.0.14
/nix/store/5i35cvxfgl9lqws13p89bra9ssj98r30-sysbench-1.0.14/share/sysbench/tests/test_run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/5i35cvxfgl9lqws13p89bra9ssj98r30-sysbench-1.0.14...
/nix/store/5i35cvxfgl9lqws13p89bra9ssj98r30-sysbench-1.0.14
```
