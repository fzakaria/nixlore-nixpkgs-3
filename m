From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: 33 -> 42
Date: Tue, 06 Feb 2018 05:40:09 +0000
Message-ID: <34648.c363316741@nixpkgs.nixlore.dev>
In-Reply-To: <34648@nixpkgs.nixlore.dev>
References: <34648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34648#issuecomment-363316741
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34648&attempt_id=e9918e74-3fe3-4a95-864b-7e02c756d97d)

Partial log (click to expand)
```
shrinking /nix/store/mkprqx30m54jbjnkc95c8rpnncsb08li-binaryen-42/bin/wasm-metadce
shrinking /nix/store/mkprqx30m54jbjnkc95c8rpnncsb08li-binaryen-42/bin/wasm-merge
shrinking /nix/store/mkprqx30m54jbjnkc95c8rpnncsb08li-binaryen-42/bin/wasm-opt
shrinking /nix/store/mkprqx30m54jbjnkc95c8rpnncsb08li-binaryen-42/bin/wasm-shell
shrinking /nix/store/mkprqx30m54jbjnkc95c8rpnncsb08li-binaryen-42/lib/libbinaryen.so
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mkprqx30m54jbjnkc95c8rpnncsb08li-binaryen-42/lib  /nix/store/mkprqx30m54jbjnkc95c8rpnncsb08li-binaryen-42/bin
patching script interpreter paths in /nix/store/mkprqx30m54jbjnkc95c8rpnncsb08li-binaryen-42
checking for references to /build in /nix/store/mkprqx30m54jbjnkc95c8rpnncsb08li-binaryen-42...
/nix/store/mkprqx30m54jbjnkc95c8rpnncsb08li-binaryen-42
```
