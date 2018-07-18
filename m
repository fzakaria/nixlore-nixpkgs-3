From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptex: 2.1.33 -> 2.3.0
Date: Wed, 18 Jul 2018 15:45:01 +0000
Message-ID: <43739.c405978151@nixpkgs.nixlore.dev>
In-Reply-To: <43739@nixpkgs.nixlore.dev>
References: <43739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43739#issuecomment-405978151
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43739&attempt_id=a30df01d-42d2-4662-96d7-e9351bab56e5)

Attempted: ptex

Partial log (click to expand)
```
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zk5qqnm8br31nbh6dina7gq48wh0hk7x-ptex-2.3.0
checking for references to /build in /nix/store/zk5qqnm8br31nbh6dina7gq48wh0hk7x-ptex-2.3.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/263kc1skjxmj0b1dxw5sjg9xl1v17q0g-ptex-2.3.0-lib
shrinking /nix/store/263kc1skjxmj0b1dxw5sjg9xl1v17q0g-ptex-2.3.0-lib/lib/libPtex.so
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/263kc1skjxmj0b1dxw5sjg9xl1v17q0g-ptex-2.3.0-lib/lib
patching script interpreter paths in /nix/store/263kc1skjxmj0b1dxw5sjg9xl1v17q0g-ptex-2.3.0-lib
checking for references to /build in /nix/store/263kc1skjxmj0b1dxw5sjg9xl1v17q0g-ptex-2.3.0-lib...
/nix/store/ygh5pp346na1hw422xpxrisj8rklqrkg-ptex-2.3.0-bin
```
