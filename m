From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libupnp: enable split outputs
Date: Sat, 27 Oct 2018 17:27:55 +0000
Message-ID: <49291.c433639584@nixpkgs.nixlore.dev>
In-Reply-To: <49291@nixpkgs.nixlore.dev>
References: <49291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49291#issuecomment-433639584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49291&attempt_id=136ae6fc-54c3-40da-bb69-f5402da9a924)

Attempted: libupnp

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/cy68nbgc684n858d0h407hmscmpy85jc-libupnp-1.8.4-dev
checking for references to /build in /nix/store/cy68nbgc684n858d0h407hmscmpy85jc-libupnp-1.8.4-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/065408hadz2fkw5r6jl62bb1qy2wlcp7-libupnp-1.8.4
shrinking /nix/store/065408hadz2fkw5r6jl62bb1qy2wlcp7-libupnp-1.8.4/lib/libixml.so.10.0.1
shrinking /nix/store/065408hadz2fkw5r6jl62bb1qy2wlcp7-libupnp-1.8.4/lib/libupnp.so.13.0.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/065408hadz2fkw5r6jl62bb1qy2wlcp7-libupnp-1.8.4/lib
patching script interpreter paths in /nix/store/065408hadz2fkw5r6jl62bb1qy2wlcp7-libupnp-1.8.4
checking for references to /build in /nix/store/065408hadz2fkw5r6jl62bb1qy2wlcp7-libupnp-1.8.4...
/nix/store/cy68nbgc684n858d0h407hmscmpy85jc-libupnp-1.8.4-dev
```
