From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgcc: Init at 7.3.0
Date: Wed, 25 Jul 2018 01:08:36 +0000
Message-ID: <44069.c407600198@nixpkgs.nixlore.dev>
In-Reply-To: <44069@nixpkgs.nixlore.dev>
References: <44069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44069#issuecomment-407600198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44069&attempt_id=d7be43e5-6f95-41b7-a393-c0346728c873)

Attempted: libgcc, libstdcxx5

Partial log (click to expand)
```
wrong ELF type
wrong ELF type
wrong ELF type
moving /nix/store/qkihfr0yjp24ls2s04q384b0zia6h2lk-libgcc-7.3.0/lib64/* to /nix/store/qkihfr0yjp24ls2s04q384b0zia6h2lk-libgcc-7.3.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/kl5cr6nbj5swaaai49zl2i05jqj5sn79-libgcc-7.3.0-dev
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kl5cr6nbj5swaaai49zl2i05jqj5sn79-libgcc-7.3.0-dev/lib
patching script interpreter paths in /nix/store/kl5cr6nbj5swaaai49zl2i05jqj5sn79-libgcc-7.3.0-dev
checking for references to /build in /nix/store/kl5cr6nbj5swaaai49zl2i05jqj5sn79-libgcc-7.3.0-dev...
error: build of '/nix/store/wjf058s0ghn1k25h9f94lkyy16ma1457-libstdc++5-3.3.6.drv' failed
```
