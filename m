From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.21.0 -> 1.22.0
Date: Fri, 17 Aug 2018 07:08:43 +0000
Message-ID: <45202.c413778047@nixpkgs.nixlore.dev>
In-Reply-To: <45202@nixpkgs.nixlore.dev>
References: <45202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45202#issuecomment-413778047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45202&attempt_id=2f3892db-fbed-4806-bbda-c7a34159e40d)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/bgii6n1si6za1ry0vbwnmiapzagcyrjm-coreutils-8.29/bin/install -c -m 644 include/uv/errno.h include/uv/threadpool.h include/uv/version.h include/uv/unix.h include/uv/linux.h '/nix/store/zznvxz127rwnq81jvag6ql0ybkl1g7i5-libuv-1.22.0/include/uv'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zznvxz127rwnq81jvag6ql0ybkl1g7i5-libuv-1.22.0
shrinking /nix/store/zznvxz127rwnq81jvag6ql0ybkl1g7i5-libuv-1.22.0/lib/libuv.so.1.0.0
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zznvxz127rwnq81jvag6ql0ybkl1g7i5-libuv-1.22.0/lib
patching script interpreter paths in /nix/store/zznvxz127rwnq81jvag6ql0ybkl1g7i5-libuv-1.22.0
checking for references to /build in /nix/store/zznvxz127rwnq81jvag6ql0ybkl1g7i5-libuv-1.22.0...
/nix/store/zznvxz127rwnq81jvag6ql0ybkl1g7i5-libuv-1.22.0
```
