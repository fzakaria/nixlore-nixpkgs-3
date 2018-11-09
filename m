From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.23.1 -> 1.23.2
Date: Fri, 09 Nov 2018 18:38:22 +0000
Message-ID: <50044.c437454413@nixpkgs.nixlore.dev>
In-Reply-To: <50044@nixpkgs.nixlore.dev>
References: <50044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50044#issuecomment-437454413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50044&attempt_id=3256170a-e45f-4bd3-b3ce-b1dd0799698b)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/ihvn6i26wzwagxi1g4yibbrga8ap7jlm-coreutils-8.30/bin/install -c -m 644 include/uv/errno.h include/uv/threadpool.h include/uv/version.h include/uv/unix.h include/uv/linux.h '/nix/store/vn0707aqy246wv0pixyp4csra4rdl0bl-libuv-1.23.2/include/uv'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vn0707aqy246wv0pixyp4csra4rdl0bl-libuv-1.23.2
shrinking /nix/store/vn0707aqy246wv0pixyp4csra4rdl0bl-libuv-1.23.2/lib/libuv.so.1.0.0
strip is /nix/store/426i2d272x6c8j4shwl1377xj2cf1ijj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vn0707aqy246wv0pixyp4csra4rdl0bl-libuv-1.23.2/lib
patching script interpreter paths in /nix/store/vn0707aqy246wv0pixyp4csra4rdl0bl-libuv-1.23.2
checking for references to /build in /nix/store/vn0707aqy246wv0pixyp4csra4rdl0bl-libuv-1.23.2...
/nix/store/vn0707aqy246wv0pixyp4csra4rdl0bl-libuv-1.23.2
```
