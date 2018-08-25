From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: remove darwin-specific derivations
Date: Sat, 25 Aug 2018 21:54:13 +0000
Message-ID: <45635.c415998920@nixpkgs.nixlore.dev>
In-Reply-To: <45635@nixpkgs.nixlore.dev>
References: <45635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45635#issuecomment-415998920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45635&attempt_id=fd126b07-09b6-44fd-a6af-f9ae7513d143)

Attempted: mesa

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/90mrdklij8yxsnrpcmq6p9zsb97gh5vf-mesa-noglu-18.1.5-drivers/lib
patching script interpreter paths in /nix/store/90mrdklij8yxsnrpcmq6p9zsb97gh5vf-mesa-noglu-18.1.5-drivers
checking for references to /build in /nix/store/90mrdklij8yxsnrpcmq6p9zsb97gh5vf-mesa-noglu-18.1.5-drivers...
shrinking RPATHs of ELF executables and libraries in /nix/store/d1hj8y5zkkrvipz4ypd5z5v3j510zlyh-mesa-noglu-18.1.5-osmesa
shrinking /nix/store/d1hj8y5zkkrvipz4ypd5z5v3j510zlyh-mesa-noglu-18.1.5-osmesa/lib/libOSMesa.so.8.0.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d1hj8y5zkkrvipz4ypd5z5v3j510zlyh-mesa-noglu-18.1.5-osmesa/lib
patching script interpreter paths in /nix/store/d1hj8y5zkkrvipz4ypd5z5v3j510zlyh-mesa-noglu-18.1.5-osmesa
checking for references to /build in /nix/store/d1hj8y5zkkrvipz4ypd5z5v3j510zlyh-mesa-noglu-18.1.5-osmesa...
/nix/store/asy9mzl1iiv2ajhg021c9kxl1ngqjn77-mesa-noglu-18.1.5
```
