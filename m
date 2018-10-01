From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 0.16.3 -> 0.17.0
Date: Mon, 01 Oct 2018 19:16:50 +0000
Message-ID: <47613.c426029202@nixpkgs.nixlore.dev>
In-Reply-To: <47613@nixpkgs.nixlore.dev>
References: <47613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47613#issuecomment-426029202
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47613&attempt_id=e8692117-15ee-4eb5-90b7-79a54db4399b)

Attempted: bitcoin

Partial log (click to expand)
```
shrinking /nix/store/0zp78scyax43qvh1dli6asm35c5a690v-bitcoin-0.17.0/bin/bitcoin-cli
shrinking /nix/store/0zp78scyax43qvh1dli6asm35c5a690v-bitcoin-0.17.0/bin/bitcoind
shrinking /nix/store/0zp78scyax43qvh1dli6asm35c5a690v-bitcoin-0.17.0/lib/libbitcoinconsensus.so.0.0.0
gzipping man pages under /nix/store/0zp78scyax43qvh1dli6asm35c5a690v-bitcoin-0.17.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0zp78scyax43qvh1dli6asm35c5a690v-bitcoin-0.17.0/lib  /nix/store/0zp78scyax43qvh1dli6asm35c5a690v-bitcoin-0.17.0/bin
patching script interpreter paths in /nix/store/0zp78scyax43qvh1dli6asm35c5a690v-bitcoin-0.17.0
checking for references to /build in /nix/store/0zp78scyax43qvh1dli6asm35c5a690v-bitcoin-0.17.0...
postPatchMkspecs
/nix/store/0zp78scyax43qvh1dli6asm35c5a690v-bitcoin-0.17.0
```
