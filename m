From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libupnp: 1.6.21 -> 1.8.3
Date: Sat, 17 Mar 2018 04:41:24 +0000
Message-ID: <37213.c373894016@nixpkgs.nixlore.dev>
In-Reply-To: <37213@nixpkgs.nixlore.dev>
References: <37213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37213#issuecomment-373894016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37213&attempt_id=8866846c-4566-4dd7-9554-32e86d2b5d8d)

Attempted: libupnp

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wg9cwb4yyygkm42f5fwplgzxqksyry27-libupnp-1.8.3
shrinking /nix/store/wg9cwb4yyygkm42f5fwplgzxqksyry27-libupnp-1.8.3/lib/libupnp.so.10.2.0
shrinking /nix/store/wg9cwb4yyygkm42f5fwplgzxqksyry27-libupnp-1.8.3/lib/libixml.so.10.0.1
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wg9cwb4yyygkm42f5fwplgzxqksyry27-libupnp-1.8.3/lib
patching script interpreter paths in /nix/store/wg9cwb4yyygkm42f5fwplgzxqksyry27-libupnp-1.8.3
checking for references to /build in /nix/store/wg9cwb4yyygkm42f5fwplgzxqksyry27-libupnp-1.8.3...
/nix/store/wg9cwb4yyygkm42f5fwplgzxqksyry27-libupnp-1.8.3
```
