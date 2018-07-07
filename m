From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysbench: 1.0.14 -> 1.0.15
Date: Sat, 07 Jul 2018 23:44:18 +0000
Message-ID: <43156.c403250188@nixpkgs.nixlore.dev>
In-Reply-To: <43156@nixpkgs.nixlore.dev>
References: <43156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43156#issuecomment-403250188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43156&attempt_id=c727a1e5-6dbf-4e00-835c-df00a0d1e516)

Attempted: sysbench

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wwwa12g8wl202ik94mi5w74xyaxm0ap5-sysbench-1.0.15
shrinking /nix/store/wwwa12g8wl202ik94mi5w74xyaxm0ap5-sysbench-1.0.15/bin/sysbench
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wwwa12g8wl202ik94mi5w74xyaxm0ap5-sysbench-1.0.15/bin
patching script interpreter paths in /nix/store/wwwa12g8wl202ik94mi5w74xyaxm0ap5-sysbench-1.0.15
/nix/store/wwwa12g8wl202ik94mi5w74xyaxm0ap5-sysbench-1.0.15/share/sysbench/tests/test_run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/wwwa12g8wl202ik94mi5w74xyaxm0ap5-sysbench-1.0.15...
/nix/store/wwwa12g8wl202ik94mi5w74xyaxm0ap5-sysbench-1.0.15
```
