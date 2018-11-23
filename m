From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixman: 0.34.0 -> 0.36.0
Date: Fri, 23 Nov 2018 23:36:23 +0000
Message-ID: <50971.c441329890@nixpkgs.nixlore.dev>
In-Reply-To: <50971@nixpkgs.nixlore.dev>
References: <50971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50971#issuecomment-441329890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50971&attempt_id=eee4812b-a02e-423e-aaeb-dac989f10e85)

Attempted: pixman

Partial log (click to expand)
```
make[2]: Leaving directory '/build/pixman-0.36.0'
make[1]: Leaving directory '/build/pixman-0.36.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/shw0zii6dr7qilwz3ifq53hmni371mkb-pixman-0.36.0
shrinking /nix/store/shw0zii6dr7qilwz3ifq53hmni371mkb-pixman-0.36.0/lib/libpixman-1.so.0.36.0
strip is /nix/store/br51frm28n8n85bs9wrcx6g8rpa42ain-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/shw0zii6dr7qilwz3ifq53hmni371mkb-pixman-0.36.0/lib
patching script interpreter paths in /nix/store/shw0zii6dr7qilwz3ifq53hmni371mkb-pixman-0.36.0
checking for references to /build/ in /nix/store/shw0zii6dr7qilwz3ifq53hmni371mkb-pixman-0.36.0...
/nix/store/shw0zii6dr7qilwz3ifq53hmni371mkb-pixman-0.36.0
```
