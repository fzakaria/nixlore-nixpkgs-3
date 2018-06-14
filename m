From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: 2018_U3 -> 2018_U4
Date: Thu, 14 Jun 2018 04:09:57 +0000
Message-ID: <41958.c397164578@nixpkgs.nixlore.dev>
In-Reply-To: <41958@nixpkgs.nixlore.dev>
References: <41958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41958#issuecomment-397164578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41958&attempt_id=6b6abe33-0f5a-4a23-b982-fddc659d6e49)

Attempted: tbb

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9wq79znbwaiyc8crjw8ig1x5q898amvj-tbb-2018_U4
shrinking /nix/store/9wq79znbwaiyc8crjw8ig1x5q898amvj-tbb-2018_U4/lib/libtbbmalloc_proxy.so.2
shrinking /nix/store/9wq79znbwaiyc8crjw8ig1x5q898amvj-tbb-2018_U4/lib/libtbbmalloc.so.2
shrinking /nix/store/9wq79znbwaiyc8crjw8ig1x5q898amvj-tbb-2018_U4/lib/libtbb.so.2
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9wq79znbwaiyc8crjw8ig1x5q898amvj-tbb-2018_U4/lib
patching script interpreter paths in /nix/store/9wq79znbwaiyc8crjw8ig1x5q898amvj-tbb-2018_U4
checking for references to /build in /nix/store/9wq79znbwaiyc8crjw8ig1x5q898amvj-tbb-2018_U4...
/nix/store/9wq79znbwaiyc8crjw8ig1x5q898amvj-tbb-2018_U4
```
