From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libextractor: 1.6 -> 1.7
Date: Wed, 18 Jul 2018 19:10:59 +0000
Message-ID: <43756.c406042336@nixpkgs.nixlore.dev>
In-Reply-To: <43756@nixpkgs.nixlore.dev>
References: <43756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43756#issuecomment-406042336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43756&attempt_id=67da83c0-025d-4bf6-85ce-426aa648c75c)

Attempted: libextractor

Partial log (click to expand)
```
shrinking /nix/store/vh1zkrlv5a0011gllgm2sh7kgx7v9ysx-libextractor-1.7/lib/libextractor/libextractor_it.so
shrinking /nix/store/vh1zkrlv5a0011gllgm2sh7kgx7v9ysx-libextractor-1.7/lib/libextractor/libextractor_dvi.so
shrinking /nix/store/vh1zkrlv5a0011gllgm2sh7kgx7v9ysx-libextractor-1.7/lib/libextractor_common.so.1.0.0
shrinking /nix/store/vh1zkrlv5a0011gllgm2sh7kgx7v9ysx-libextractor-1.7/lib/libextractor.so.3.1.6
gzipping man pages under /nix/store/vh1zkrlv5a0011gllgm2sh7kgx7v9ysx-libextractor-1.7/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vh1zkrlv5a0011gllgm2sh7kgx7v9ysx-libextractor-1.7/lib  /nix/store/vh1zkrlv5a0011gllgm2sh7kgx7v9ysx-libextractor-1.7/bin
patching script interpreter paths in /nix/store/vh1zkrlv5a0011gllgm2sh7kgx7v9ysx-libextractor-1.7
checking for references to /build in /nix/store/vh1zkrlv5a0011gllgm2sh7kgx7v9ysx-libextractor-1.7...
/nix/store/vh1zkrlv5a0011gllgm2sh7kgx7v9ysx-libextractor-1.7
```
