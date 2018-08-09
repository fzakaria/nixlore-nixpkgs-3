From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remake: fix build with glibc2.27
Date: Thu, 09 Aug 2018 20:49:37 +0000
Message-ID: <44838.c411892271@nixpkgs.nixlore.dev>
In-Reply-To: <44838@nixpkgs.nixlore.dev>
References: <44838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44838#issuecomment-411892271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44838&attempt_id=2673ffb6-4c94-4797-8b08-3eecb412630d)

Attempted: remake

Partial log (click to expand)
```
make[1]: Leaving directory '/build/remake-4.1+dbg1.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/aaqbnar10kpf5zms6ajh598as0x30qd4-remake-4.1+dbg-1.1
shrinking /nix/store/aaqbnar10kpf5zms6ajh598as0x30qd4-remake-4.1+dbg-1.1/bin/remake
gzipping man pages under /nix/store/aaqbnar10kpf5zms6ajh598as0x30qd4-remake-4.1+dbg-1.1/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aaqbnar10kpf5zms6ajh598as0x30qd4-remake-4.1+dbg-1.1/bin
patching script interpreter paths in /nix/store/aaqbnar10kpf5zms6ajh598as0x30qd4-remake-4.1+dbg-1.1
checking for references to /build in /nix/store/aaqbnar10kpf5zms6ajh598as0x30qd4-remake-4.1+dbg-1.1...
/nix/store/aaqbnar10kpf5zms6ajh598as0x30qd4-remake-4.1+dbg-1.1
```
