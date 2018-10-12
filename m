From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.evdi: 1.5.0 -> 1.5.0.2
Date: Fri, 12 Oct 2018 21:18:17 +0000
Message-ID: <46280.c429465178@nixpkgs.nixlore.dev>
In-Reply-To: <46280@nixpkgs.nixlore.dev>
References: <46280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46280#issuecomment-429465178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46280&attempt_id=81a14fcc-6b4e-4489-a80e-3e669a003f58)

Attempted: linuxPackages.evdi

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0rrj8vqfqpfqxcjrv75gizn6fv7fd3rh-evdi-1.5.0.2
shrinking /nix/store/0rrj8vqfqpfqxcjrv75gizn6fv7fd3rh-evdi-1.5.0.2/lib/modules/4.14.75/kernel/drivers/gpu/drm/evdi/evdi.ko
wrong ELF type
shrinking /nix/store/0rrj8vqfqpfqxcjrv75gizn6fv7fd3rh-evdi-1.5.0.2/lib/libevdi.so
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0rrj8vqfqpfqxcjrv75gizn6fv7fd3rh-evdi-1.5.0.2/lib
patching script interpreter paths in /nix/store/0rrj8vqfqpfqxcjrv75gizn6fv7fd3rh-evdi-1.5.0.2
checking for references to /build in /nix/store/0rrj8vqfqpfqxcjrv75gizn6fv7fd3rh-evdi-1.5.0.2...
wrong ELF type
/nix/store/0rrj8vqfqpfqxcjrv75gizn6fv7fd3rh-evdi-1.5.0.2
```
