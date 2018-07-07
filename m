From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysbench: 1.0.14 -> 1.0.15
Date: Sat, 07 Jul 2018 23:41:14 +0000
Message-ID: <43156.c403250079@nixpkgs.nixlore.dev>
In-Reply-To: <43156@nixpkgs.nixlore.dev>
References: <43156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43156#issuecomment-403250079
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43156&attempt_id=9bb5d4d4-9e6c-4367-9a86-b4ae72519d2b)

Attempted: sysbench

Partial log (click to expand)
```
make[2]: Leaving directory '/tmp/nix-build-sysbench-1.0.15.drv-0/source'
make[1]: Leaving directory '/tmp/nix-build-sysbench-1.0.15.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d38k13a5278iwcvshwly612xn0997rg5-sysbench-1.0.15
shrinking /nix/store/d38k13a5278iwcvshwly612xn0997rg5-sysbench-1.0.15/bin/sysbench
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d38k13a5278iwcvshwly612xn0997rg5-sysbench-1.0.15/bin 
patching script interpreter paths in /nix/store/d38k13a5278iwcvshwly612xn0997rg5-sysbench-1.0.15
/nix/store/d38k13a5278iwcvshwly612xn0997rg5-sysbench-1.0.15/share/sysbench/tests/test_run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /tmp/nix-build-sysbench-1.0.15.drv-0 in /nix/store/d38k13a5278iwcvshwly612xn0997rg5-sysbench-1.0.15...
```
