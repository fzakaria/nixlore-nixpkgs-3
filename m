From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.21.0 -> 1.22.0
Date: Fri, 17 Aug 2018 07:13:55 +0000
Message-ID: <45202.c413779032@nixpkgs.nixlore.dev>
In-Reply-To: <45202@nixpkgs.nixlore.dev>
References: <45202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45202#issuecomment-413779032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45202&attempt_id=eb1a752b-5614-4951-b540-daa0b95ba56a)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/4pzf0bqxypqiwyi0qcvbcwl1j2ck5613-coreutils-8.29/bin/install -c -m 644 include/uv/errno.h include/uv/threadpool.h include/uv/version.h include/uv/unix.h include/uv/linux.h '/nix/store/bi2ggf5ir2fjdz1sdyd61ks0av1k8rrs-libuv-1.22.0/include/uv'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bi2ggf5ir2fjdz1sdyd61ks0av1k8rrs-libuv-1.22.0
shrinking /nix/store/bi2ggf5ir2fjdz1sdyd61ks0av1k8rrs-libuv-1.22.0/lib/libuv.so.1.0.0
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bi2ggf5ir2fjdz1sdyd61ks0av1k8rrs-libuv-1.22.0/lib
patching script interpreter paths in /nix/store/bi2ggf5ir2fjdz1sdyd61ks0av1k8rrs-libuv-1.22.0
checking for references to /build in /nix/store/bi2ggf5ir2fjdz1sdyd61ks0av1k8rrs-libuv-1.22.0...
/nix/store/bi2ggf5ir2fjdz1sdyd61ks0av1k8rrs-libuv-1.22.0
```
