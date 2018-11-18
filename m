From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twa: 1.6.0 -> 1.6.2
Date: Sun, 18 Nov 2018 07:56:45 +0000
Message-ID: <50552.c439674554@nixpkgs.nixlore.dev>
In-Reply-To: <50552@nixpkgs.nixlore.dev>
References: <50552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50552#issuecomment-439674554
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50552&attempt_id=1e9853e8-3d3a-4bb2-bb6c-a21192e0c207)

Attempted: twa

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1jwbhrgvksgd4q21gy0gr0jnxs0s8x3c-twa-1.6.2
gzipping man pages under /nix/store/1jwbhrgvksgd4q21gy0gr0jnxs0s8x3c-twa-1.6.2/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1jwbhrgvksgd4q21gy0gr0jnxs0s8x3c-twa-1.6.2/bin
patching script interpreter paths in /nix/store/1jwbhrgvksgd4q21gy0gr0jnxs0s8x3c-twa-1.6.2
/nix/store/1jwbhrgvksgd4q21gy0gr0jnxs0s8x3c-twa-1.6.2/bin/tscore: interpreter directive changed from "/usr/bin/awk -f" to "/nix/store/h1z344s6hy8pj4qddnpkia8xwjbky48j-gawk-4.2.1/bin/awk -f"
/nix/store/1jwbhrgvksgd4q21gy0gr0jnxs0s8x3c-twa-1.6.2/bin/.twa-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/1jwbhrgvksgd4q21gy0gr0jnxs0s8x3c-twa-1.6.2...
/nix/store/1jwbhrgvksgd4q21gy0gr0jnxs0s8x3c-twa-1.6.2
```
