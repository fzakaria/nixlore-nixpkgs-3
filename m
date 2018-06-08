From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] udisks 2.1.6 -> 2.7.6
Date: Fri, 08 Jun 2018 21:05:55 +0000
Message-ID: <41723.c395890244@nixpkgs.nixlore.dev>
In-Reply-To: <41723@nixpkgs.nixlore.dev>
References: <41723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41723#issuecomment-395890244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41723&attempt_id=47a034fe-2273-4198-9a35-62207c9e8d8f)

Attempted: libblockdev, libbytesize, libndctl, udisks2, volume_key

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/s22rnmiz605d5a0q77q9skzrglj2c51l-libndctl-60.3
checking for references to /build in /nix/store/s22rnmiz605d5a0q77q9skzrglj2c51l-libndctl-60.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/ammyk03pw4bfv8sn487my8z0i8nssz9w-libndctl-60.3-dev
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ammyk03pw4bfv8sn487my8z0i8nssz9w-libndctl-60.3-dev/lib
patching script interpreter paths in /nix/store/ammyk03pw4bfv8sn487my8z0i8nssz9w-libndctl-60.3-dev
checking for references to /build in /nix/store/ammyk03pw4bfv8sn487my8z0i8nssz9w-libndctl-60.3-dev...
cannot build derivation '/nix/store/99b3sc69yn5nm8h0gkxx3zqgz3jhlrxk-libblockdev-2.17.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q88xxd5wm2rrk1xdihp39r71wm2ji4xr-udisks-2.7.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8hwkfya9q2g2z3bnmqcmwf39yml6wj0m-volume_key-0.3.10.drv', '/nix/store/99b3sc69yn5nm8h0gkxx3zqgz3jhlrxk-libblockdev-2.17.drv', '/nix/store/q88xxd5wm2rrk1xdihp39r71wm2ji4xr-udisks-2.7.6.drv' failed
```
