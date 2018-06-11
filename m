From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] udisks 2.1.6 -> 2.7.6
Date: Mon, 11 Jun 2018 11:53:05 +0000
Message-ID: <41723.c396217133@nixpkgs.nixlore.dev>
In-Reply-To: <41723@nixpkgs.nixlore.dev>
References: <41723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41723#issuecomment-396217133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41723&attempt_id=bbcada4c-e35d-4708-93e4-4d300e333aa6)

Attempted: gvfs

The following builds were skipped because they don't evaluate on aarch64-linux: udiskie

Partial log (click to expand)
```
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xf4rwv7bvfr32mx7ws59h9rd5gmrmxn6-udisks-2.7.6-dev/lib
patching script interpreter paths in /nix/store/xf4rwv7bvfr32mx7ws59h9rd5gmrmxn6-udisks-2.7.6-dev
checking for references to /build in /nix/store/xf4rwv7bvfr32mx7ws59h9rd5gmrmxn6-udisks-2.7.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/fcybync9vw8fnz5r3v2n3fqnpm8c7hqg-udisks-2.7.6-devdoc
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fcybync9vw8fnz5r3v2n3fqnpm8c7hqg-udisks-2.7.6-devdoc
checking for references to /build in /nix/store/fcybync9vw8fnz5r3v2n3fqnpm8c7hqg-udisks-2.7.6-devdoc...
cannot build derivation '/nix/store/jnv7nqrsjskw32rcj7b5j37iqq284g8n-gvfs-1.36.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jnv7nqrsjskw32rcj7b5j37iqq284g8n-gvfs-1.36.2.drv' failed
```
