From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.vim-go: use the correct motion derivation for the dependency
Date: Thu, 15 Nov 2018 02:37:06 +0000
Message-ID: <50381.c438895254@nixpkgs.nixlore.dev>
In-Reply-To: <50381@nixpkgs.nixlore.dev>
References: <50381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50381#issuecomment-438895254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50381&attempt_id=86449e3f-2b00-40a2-847b-49775744daab)

Attempted: go-motion

The following builds were skipped because they don't evaluate on aarch64-linux: vimPlugins.vim-go

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ry1pi9qjnxilfdnrlqag4prdyzh5q1q2-motion-unstable-2018-04-09-bin
shrinking /nix/store/ry1pi9qjnxilfdnrlqag4prdyzh5q1q2-motion-unstable-2018-04-09-bin/bin/motion
cannot find section .dynamic
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ry1pi9qjnxilfdnrlqag4prdyzh5q1q2-motion-unstable-2018-04-09-bin/bin
patching script interpreter paths in /nix/store/ry1pi9qjnxilfdnrlqag4prdyzh5q1q2-motion-unstable-2018-04-09-bin
checking for references to /build in /nix/store/ry1pi9qjnxilfdnrlqag4prdyzh5q1q2-motion-unstable-2018-04-09-bin...
cannot find section .dynamic
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/ry1pi9qjnxilfdnrlqag4prdyzh5q1q2-motion-unstable-2018-04-09-bin
```
