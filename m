From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.23.0 -> 1.23.1
Date: Wed, 03 Oct 2018 15:03:07 +0000
Message-ID: <47763.c426671099@nixpkgs.nixlore.dev>
In-Reply-To: <47763@nixpkgs.nixlore.dev>
References: <47763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47763#issuecomment-426671099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47763&attempt_id=0a78fbcd-216e-42a3-909b-99c26d7277c3)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/hr4y6cdbg56hc8b6vjdim5p7247gkk8z-coreutils-8.30/bin/install -c -m 644 include/uv/errno.h include/uv/threadpool.h include/uv/version.h include/uv/unix.h include/uv/linux.h '/nix/store/cd95xj6vrkl0ppfipiv221kyyz7f28wj-libuv-1.23.1/include/uv'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cd95xj6vrkl0ppfipiv221kyyz7f28wj-libuv-1.23.1
shrinking /nix/store/cd95xj6vrkl0ppfipiv221kyyz7f28wj-libuv-1.23.1/lib/libuv.so.1.0.0
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cd95xj6vrkl0ppfipiv221kyyz7f28wj-libuv-1.23.1/lib
patching script interpreter paths in /nix/store/cd95xj6vrkl0ppfipiv221kyyz7f28wj-libuv-1.23.1
checking for references to /build in /nix/store/cd95xj6vrkl0ppfipiv221kyyz7f28wj-libuv-1.23.1...
/nix/store/cd95xj6vrkl0ppfipiv221kyyz7f28wj-libuv-1.23.1
```
