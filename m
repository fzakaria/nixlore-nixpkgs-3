From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nfs-utils: 2.1.1 -> 2.3.2, integrate libnfsidmap
Date: Thu, 30 Aug 2018 18:18:26 +0000
Message-ID: <45748.c417418012@nixpkgs.nixlore.dev>
In-Reply-To: <45748@nixpkgs.nixlore.dev>
References: <45748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45748#issuecomment-417418012
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45748&attempt_id=a2f9db49-bb88-4c6e-9920-ccc8ddb76cc5)

Attempted: nfs-utils

Partial log (click to expand)
```
shrinking /nix/store/jqkqx5bhxmrss709z3qynpm3xyni302s-nfs-utils-2.3.2-lib/lib/libnfsidmap.so.1.0.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jqkqx5bhxmrss709z3qynpm3xyni302s-nfs-utils-2.3.2-lib/lib
patching script interpreter paths in /nix/store/jqkqx5bhxmrss709z3qynpm3xyni302s-nfs-utils-2.3.2-lib
checking for references to /build in /nix/store/jqkqx5bhxmrss709z3qynpm3xyni302s-nfs-utils-2.3.2-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/kcy8wbnxpj8zhhj4x7480vs6p0nrp1yp-nfs-utils-2.3.2-man
gzipping man pages under /nix/store/kcy8wbnxpj8zhhj4x7480vs6p0nrp1yp-nfs-utils-2.3.2-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kcy8wbnxpj8zhhj4x7480vs6p0nrp1yp-nfs-utils-2.3.2-man
checking for references to /build in /nix/store/kcy8wbnxpj8zhhj4x7480vs6p0nrp1yp-nfs-utils-2.3.2-man...
```
