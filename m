From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelp: 1.2.17 -> 1.2.18
Date: Thu, 20 Sep 2018 17:16:25 +0000
Message-ID: <47014.c423263312@nixpkgs.nixlore.dev>
In-Reply-To: <47014@nixpkgs.nixlore.dev>
References: <47014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47014#issuecomment-423263312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47014&attempt_id=0a1cbac5-b94e-44ae-b6b9-1393d77f37a0)

Attempted: librelp

Partial log (click to expand)
```
make[2]: Leaving directory '/build/librelp-1.2.18'
make[1]: Leaving directory '/build/librelp-1.2.18'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r7q3040vnkz9rcvdjvza3k0vlpjk4d01-librelp-1.2.18
shrinking /nix/store/r7q3040vnkz9rcvdjvza3k0vlpjk4d01-librelp-1.2.18/lib/librelp.so.0.4.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r7q3040vnkz9rcvdjvza3k0vlpjk4d01-librelp-1.2.18/lib
patching script interpreter paths in /nix/store/r7q3040vnkz9rcvdjvza3k0vlpjk4d01-librelp-1.2.18
checking for references to /build in /nix/store/r7q3040vnkz9rcvdjvza3k0vlpjk4d01-librelp-1.2.18...
/nix/store/r7q3040vnkz9rcvdjvza3k0vlpjk4d01-librelp-1.2.18
```
