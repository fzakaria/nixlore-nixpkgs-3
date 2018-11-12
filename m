From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: Add preload wrapper for stat()
Date: Mon, 12 Nov 2018 12:28:39 +0000
Message-ID: <50267.c437861333@nixpkgs.nixlore.dev>
In-Reply-To: <50267@nixpkgs.nixlore.dev>
References: <50267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50267#issuecomment-437861333
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50267&attempt_id=9485129b-a143-4133-8684-18fec1bc51d7)

Attempted: libredirect

Partial log (click to expand)
```
'libredirect.so' -> '/nix/store/by7v7vghrs0qk4wbcqmh0rsycw8dvbpj-libredirect-0/lib/libredirect.so'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/by7v7vghrs0qk4wbcqmh0rsycw8dvbpj-libredirect-0
shrinking /nix/store/by7v7vghrs0qk4wbcqmh0rsycw8dvbpj-libredirect-0/lib/libredirect.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/by7v7vghrs0qk4wbcqmh0rsycw8dvbpj-libredirect-0/lib
patching script interpreter paths in /nix/store/by7v7vghrs0qk4wbcqmh0rsycw8dvbpj-libredirect-0
checking for references to /build in /nix/store/by7v7vghrs0qk4wbcqmh0rsycw8dvbpj-libredirect-0...
running install tests
/nix/store/by7v7vghrs0qk4wbcqmh0rsycw8dvbpj-libredirect-0
```
