From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.23.0 -> 1.23.1
Date: Wed, 03 Oct 2018 15:54:08 +0000
Message-ID: <47763.c426690622@nixpkgs.nixlore.dev>
In-Reply-To: <47763@nixpkgs.nixlore.dev>
References: <47763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47763#issuecomment-426690622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47763&attempt_id=49a58b1e-aae3-47aa-831d-1de46776864d)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/5s4072bfj6q40mhw5hgb8y4lbmgwrbga-coreutils-8.30/bin/install -c -m 644 include/uv/errno.h include/uv/threadpool.h include/uv/version.h include/uv/unix.h include/uv/linux.h '/nix/store/aqkxbynxniipq913kqjh0bhhpqsqm6d2-libuv-1.23.1/include/uv'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/aqkxbynxniipq913kqjh0bhhpqsqm6d2-libuv-1.23.1
shrinking /nix/store/aqkxbynxniipq913kqjh0bhhpqsqm6d2-libuv-1.23.1/lib/libuv.so.1.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aqkxbynxniipq913kqjh0bhhpqsqm6d2-libuv-1.23.1/lib
patching script interpreter paths in /nix/store/aqkxbynxniipq913kqjh0bhhpqsqm6d2-libuv-1.23.1
checking for references to /build in /nix/store/aqkxbynxniipq913kqjh0bhhpqsqm6d2-libuv-1.23.1...
/nix/store/aqkxbynxniipq913kqjh0bhhpqsqm6d2-libuv-1.23.1
```
