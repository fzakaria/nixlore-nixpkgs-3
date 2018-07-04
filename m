From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.20.3 -> 1.21.0
Date: Wed, 04 Jul 2018 05:26:50 +0000
Message-ID: <42986.c402367030@nixpkgs.nixlore.dev>
In-Reply-To: <42986@nixpkgs.nixlore.dev>
References: <42986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42986#issuecomment-402367030
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42986&attempt_id=4c93e919-d1c6-4c63-99cd-c28af2bf261b)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/kzkid23xcd26f19yh2kxi7v19m3ra315-coreutils-8.29/bin/install -c -m 644 include/uv/errno.h include/uv/threadpool.h include/uv/version.h include/uv/unix.h include/uv/linux.h '/nix/store/9phgdw3jc19952riaz1x0fjqdz810x5f-libuv-1.21.0/include/uv'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9phgdw3jc19952riaz1x0fjqdz810x5f-libuv-1.21.0
shrinking /nix/store/9phgdw3jc19952riaz1x0fjqdz810x5f-libuv-1.21.0/lib/libuv.so.1.0.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9phgdw3jc19952riaz1x0fjqdz810x5f-libuv-1.21.0/lib
patching script interpreter paths in /nix/store/9phgdw3jc19952riaz1x0fjqdz810x5f-libuv-1.21.0
checking for references to /build in /nix/store/9phgdw3jc19952riaz1x0fjqdz810x5f-libuv-1.21.0...
/nix/store/9phgdw3jc19952riaz1x0fjqdz810x5f-libuv-1.21.0
```
