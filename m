From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.23.1 -> 1.23.2
Date: Mon, 22 Oct 2018 21:37:28 +0000
Message-ID: <48820.c431997864@nixpkgs.nixlore.dev>
In-Reply-To: <48820@nixpkgs.nixlore.dev>
References: <48820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48820#issuecomment-431997864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48820&attempt_id=d0e4c371-7eb4-4701-ab79-c33c96a7dcc8)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/5s4072bfj6q40mhw5hgb8y4lbmgwrbga-coreutils-8.30/bin/install -c -m 644 include/uv/errno.h include/uv/threadpool.h include/uv/version.h include/uv/unix.h include/uv/linux.h '/nix/store/r6hv3w2cqp65n3y20zp2k246nyjbiwsh-libuv-1.23.2/include/uv'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r6hv3w2cqp65n3y20zp2k246nyjbiwsh-libuv-1.23.2
shrinking /nix/store/r6hv3w2cqp65n3y20zp2k246nyjbiwsh-libuv-1.23.2/lib/libuv.so.1.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r6hv3w2cqp65n3y20zp2k246nyjbiwsh-libuv-1.23.2/lib
patching script interpreter paths in /nix/store/r6hv3w2cqp65n3y20zp2k246nyjbiwsh-libuv-1.23.2
checking for references to /build in /nix/store/r6hv3w2cqp65n3y20zp2k246nyjbiwsh-libuv-1.23.2...
/nix/store/r6hv3w2cqp65n3y20zp2k246nyjbiwsh-libuv-1.23.2
```
