From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iperf2: 2.0.11 -> 2.0.12
Date: Thu, 28 Jun 2018 02:51:50 +0000
Message-ID: <42700.c400894390@nixpkgs.nixlore.dev>
In-Reply-To: <42700@nixpkgs.nixlore.dev>
References: <42700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42700#issuecomment-400894390
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42700&attempt_id=50dd59e2-faf7-45ec-9fde-c21785dc15df)

Attempted: iperf2

Partial log (click to expand)
```
make[1]: Leaving directory '/build/iperf-2.0.12'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qb24vrlpx486n2lcacm9scisfq2f424b-iperf-2.0.12
shrinking /nix/store/qb24vrlpx486n2lcacm9scisfq2f424b-iperf-2.0.12/bin/iperf
gzipping man pages under /nix/store/qb24vrlpx486n2lcacm9scisfq2f424b-iperf-2.0.12/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qb24vrlpx486n2lcacm9scisfq2f424b-iperf-2.0.12/bin
patching script interpreter paths in /nix/store/qb24vrlpx486n2lcacm9scisfq2f424b-iperf-2.0.12
checking for references to /build in /nix/store/qb24vrlpx486n2lcacm9scisfq2f424b-iperf-2.0.12...
/nix/store/qb24vrlpx486n2lcacm9scisfq2f424b-iperf-2.0.12
```
