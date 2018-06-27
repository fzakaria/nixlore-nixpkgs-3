From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 3.15.0 -> 3.15.3
Date: Wed, 27 Jun 2018 20:23:41 +0000
Message-ID: <42670.c400816606@nixpkgs.nixlore.dev>
In-Reply-To: <42670@nixpkgs.nixlore.dev>
References: <42670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42670#issuecomment-400816606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42670&attempt_id=7666534a-b516-4c34-a804-3272510df22c)

Attempted: wolfssl

Partial log (click to expand)
```
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kkrvn7nyfjmr4jv4xg3xfmh36d96l913-wolfssl-3.15.3-doc
checking for references to /build in /nix/store/kkrvn7nyfjmr4jv4xg3xfmh36d96l913-wolfssl-3.15.3-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/iqvr0y2dhhc8xc80kdxs528yqwknw5z0-wolfssl-3.15.3-lib
shrinking /nix/store/iqvr0y2dhhc8xc80kdxs528yqwknw5z0-wolfssl-3.15.3-lib/lib/libwolfssl.so.18.0.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iqvr0y2dhhc8xc80kdxs528yqwknw5z0-wolfssl-3.15.3-lib/lib
patching script interpreter paths in /nix/store/iqvr0y2dhhc8xc80kdxs528yqwknw5z0-wolfssl-3.15.3-lib
checking for references to /build in /nix/store/iqvr0y2dhhc8xc80kdxs528yqwknw5z0-wolfssl-3.15.3-lib...
/nix/store/66s6i48n7qy33b4xsvvzsn79mq6f44lw-wolfssl-3.15.3
```
