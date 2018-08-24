From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.21.0 -> 1.23.0
Date: Fri, 24 Aug 2018 09:30:12 +0000
Message-ID: <45562.c415706057@nixpkgs.nixlore.dev>
In-Reply-To: <45562@nixpkgs.nixlore.dev>
References: <45562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45562#issuecomment-415706057
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45562&attempt_id=7ac29190-aa34-439b-82f2-5a3b6701639f)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/ck0x3a6c5g3764cdsrds5h4bgy0xmfyp-coreutils-8.29/bin/install -c -m 644 include/uv/errno.h include/uv/threadpool.h include/uv/version.h include/uv/unix.h include/uv/linux.h '/nix/store/r6k551y36j12zmrapzg2q45ghra8zy95-libuv-1.23.0/include/uv'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r6k551y36j12zmrapzg2q45ghra8zy95-libuv-1.23.0
shrinking /nix/store/r6k551y36j12zmrapzg2q45ghra8zy95-libuv-1.23.0/lib/libuv.so.1.0.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r6k551y36j12zmrapzg2q45ghra8zy95-libuv-1.23.0/lib
patching script interpreter paths in /nix/store/r6k551y36j12zmrapzg2q45ghra8zy95-libuv-1.23.0
checking for references to /build in /nix/store/r6k551y36j12zmrapzg2q45ghra8zy95-libuv-1.23.0...
/nix/store/r6k551y36j12zmrapzg2q45ghra8zy95-libuv-1.23.0
```
