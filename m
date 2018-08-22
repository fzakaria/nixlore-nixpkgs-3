From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: fix hwloc NUMA cpu allocation capability
Date: Wed, 22 Aug 2018 21:13:17 +0000
Message-ID: <45459.c415182175@nixpkgs.nixlore.dev>
In-Reply-To: <45459@nixpkgs.nixlore.dev>
References: <45459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45459#issuecomment-415182175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45459&attempt_id=a95eec23-b0f7-4b41-9f4a-b35f1b3b8870)

Attempted: openmpi

Partial log (click to expand)
```
shrinking /nix/store/9r553a0zyfz8bmrim61nw2gzv5czsj4v-openmpi-3.1.0/lib/libopen-rte.so.40.10.0
shrinking /nix/store/9r553a0zyfz8bmrim61nw2gzv5czsj4v-openmpi-3.1.0/lib/libompitrace.so.40.10.0
shrinking /nix/store/9r553a0zyfz8bmrim61nw2gzv5czsj4v-openmpi-3.1.0/lib/libmpi_mpifh.so.40.10.0
shrinking /nix/store/9r553a0zyfz8bmrim61nw2gzv5czsj4v-openmpi-3.1.0/lib/openmpi/libompi_dbg_msgq.so
gzipping man pages under /nix/store/9r553a0zyfz8bmrim61nw2gzv5czsj4v-openmpi-3.1.0/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/9r553a0zyfz8bmrim61nw2gzv5czsj4v-openmpi-3.1.0/lib  /nix/store/9r553a0zyfz8bmrim61nw2gzv5czsj4v-openmpi-3.1.0/bin
patching script interpreter paths in /nix/store/9r553a0zyfz8bmrim61nw2gzv5czsj4v-openmpi-3.1.0
checking for references to /build in /nix/store/9r553a0zyfz8bmrim61nw2gzv5czsj4v-openmpi-3.1.0...
/nix/store/9r553a0zyfz8bmrim61nw2gzv5czsj4v-openmpi-3.1.0
```
