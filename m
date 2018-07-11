From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndctl: 61.1 -> 61.2
Date: Wed, 11 Jul 2018 09:48:36 +0000
Message-ID: <43332.c404111275@nixpkgs.nixlore.dev>
In-Reply-To: <43332@nixpkgs.nixlore.dev>
References: <43332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43332#issuecomment-404111275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43332&attempt_id=b8e7e378-16d8-4271-a421-cd6492d9a10d)

Attempted: libblockdev

The following builds were skipped because they don't evaluate on aarch64-linux: gfvs

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0md3bksndjlndahfhsi0530sgx25aw5z-libblockdev-2.18-dev
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0md3bksndjlndahfhsi0530sgx25aw5z-libblockdev-2.18-dev/lib
patching script interpreter paths in /nix/store/0md3bksndjlndahfhsi0530sgx25aw5z-libblockdev-2.18-dev
checking for references to /build in /nix/store/0md3bksndjlndahfhsi0530sgx25aw5z-libblockdev-2.18-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/92rli3f7b63b19njxywfiwvvaz0bq3qq-libblockdev-2.18-devdoc
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/92rli3f7b63b19njxywfiwvvaz0bq3qq-libblockdev-2.18-devdoc
checking for references to /build in /nix/store/92rli3f7b63b19njxywfiwvvaz0bq3qq-libblockdev-2.18-devdoc...
/nix/store/1m6q2hq7gbvdbrwpdh91p7dah83jbi2f-libblockdev-2.18
```
