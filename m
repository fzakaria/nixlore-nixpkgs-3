From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost167: Add lockfree next_prior patch
Date: Sat, 14 Jul 2018 22:02:22 +0000
Message-ID: <43313.c405052797@nixpkgs.nixlore.dev>
In-Reply-To: <43313@nixpkgs.nixlore.dev>
References: <43313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43313#issuecomment-405052797
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43313&attempt_id=284664ea-9b61-4ebd-b39c-8a6577e78240)

Attempted: boost167

Partial log (click to expand)
```
shrinking /nix/store/0dsn3w1kblpap24m1dbcllbdsbq930pw-boost-1.67_0/lib/libboost_coroutine.so.1.67.0
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0dsn3w1kblpap24m1dbcllbdsbq930pw-boost-1.67_0/lib 
patching script interpreter paths in /nix/store/0dsn3w1kblpap24m1dbcllbdsbq930pw-boost-1.67_0
checking for references to /tmp/nix-build-boost-1.67_0.drv-0 in /nix/store/0dsn3w1kblpap24m1dbcllbdsbq930pw-boost-1.67_0...
shrinking RPATHs of ELF executables and libraries in /nix/store/n4lcqa7zsq578x0q6b7dsb1xxawaxix7-boost-1.67_0-dev
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/n4lcqa7zsq578x0q6b7dsb1xxawaxix7-boost-1.67_0-dev
checking for references to /tmp/nix-build-boost-1.67_0.drv-0 in /nix/store/n4lcqa7zsq578x0q6b7dsb1xxawaxix7-boost-1.67_0-dev...
/nix/store/0dsn3w1kblpap24m1dbcllbdsbq930pw-boost-1.67_0
```
