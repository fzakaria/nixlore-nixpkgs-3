From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkcs11helper: 1.22 -> 1.23
Date: Wed, 06 Jun 2018 05:41:48 +0000
Message-ID: <41530.c394946667@nixpkgs.nixlore.dev>
In-Reply-To: <41530@nixpkgs.nixlore.dev>
References: <41530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41530#issuecomment-394946667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41530&attempt_id=558b0601-ea36-4585-b8e3-517146f37ad2)

Attempted: pkcs11helper

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rlnkkc6irzr02swmncpjic9b3g21i9pq-pkcs11-helper-1.23
shrinking /nix/store/rlnkkc6irzr02swmncpjic9b3g21i9pq-pkcs11-helper-1.23/lib/libpkcs11-helper.so.1.0.0
gzipping man pages under /nix/store/rlnkkc6irzr02swmncpjic9b3g21i9pq-pkcs11-helper-1.23/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rlnkkc6irzr02swmncpjic9b3g21i9pq-pkcs11-helper-1.23/lib
patching script interpreter paths in /nix/store/rlnkkc6irzr02swmncpjic9b3g21i9pq-pkcs11-helper-1.23
checking for references to /build in /nix/store/rlnkkc6irzr02swmncpjic9b3g21i9pq-pkcs11-helper-1.23...
/nix/store/rlnkkc6irzr02swmncpjic9b3g21i9pq-pkcs11-helper-1.23
```
