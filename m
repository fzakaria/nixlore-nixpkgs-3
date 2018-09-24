From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtins: 3.5 -> 4.0
Date: Mon, 24 Sep 2018 21:54:10 +0000
Message-ID: <38208.c424138455@nixpkgs.nixlore.dev>
In-Reply-To: <38208@nixpkgs.nixlore.dev>
References: <38208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38208#issuecomment-424138455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38208&attempt_id=71ef486a-0e6a-4097-8585-a55c57fc58a7)

Attempted: compactor

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4dw7vrr0zjhqplc71abhlcyx7aws12ns-compactor-0.11.1
shrinking /nix/store/4dw7vrr0zjhqplc71abhlcyx7aws12ns-compactor-0.11.1/bin/inspector
shrinking /nix/store/4dw7vrr0zjhqplc71abhlcyx7aws12ns-compactor-0.11.1/bin/compactor
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4dw7vrr0zjhqplc71abhlcyx7aws12ns-compactor-0.11.1/bin
patching script interpreter paths in /nix/store/4dw7vrr0zjhqplc71abhlcyx7aws12ns-compactor-0.11.1
checking for references to /build in /nix/store/4dw7vrr0zjhqplc71abhlcyx7aws12ns-compactor-0.11.1...
/nix/store/4dw7vrr0zjhqplc71abhlcyx7aws12ns-compactor-0.11.1
```
