From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] udisks 2.1.6 -> 2.7.6
Date: Fri, 08 Jun 2018 21:00:38 +0000
Message-ID: <41723.c395889020@nixpkgs.nixlore.dev>
In-Reply-To: <41723@nixpkgs.nixlore.dev>
References: <41723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41723#issuecomment-395889020
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41723&attempt_id=2f053b62-ded4-461c-8408-996a3c7d1dfd)

Attempted: libblockdev, libbytesize, libndctl, udisks2, volume_key

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/ndmn8cw3gfd8bmyyrbpvrpwlhk967jh5-libndctl-60.3
checking for references to /build in /nix/store/ndmn8cw3gfd8bmyyrbpvrpwlhk967jh5-libndctl-60.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/64rwgrfkz1qgrdadrzvgia9r298am3qb-libndctl-60.3-dev
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/64rwgrfkz1qgrdadrzvgia9r298am3qb-libndctl-60.3-dev/lib
patching script interpreter paths in /nix/store/64rwgrfkz1qgrdadrzvgia9r298am3qb-libndctl-60.3-dev
checking for references to /build in /nix/store/64rwgrfkz1qgrdadrzvgia9r298am3qb-libndctl-60.3-dev...
cannot build derivation '/nix/store/2zp9fy0rz0krx59r4j53xcmfsz0g4xmf-libblockdev-2.17.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pa0qvzmz9h9kxfzs0aj65crpdhdklg7c-udisks-2.7.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2zp9fy0rz0krx59r4j53xcmfsz0g4xmf-libblockdev-2.17.drv', '/nix/store/pa0qvzmz9h9kxfzs0aj65crpdhdklg7c-udisks-2.7.6.drv', '/nix/store/x132wqqf1a5qlzjxhv90gpya2kxyqd1m-volume_key-0.3.10.drv' failed
```
