From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix qca-qt5 build on darwin
Date: Wed, 14 Mar 2018 18:30:09 +0000
Message-ID: <36930.c373128477@nixpkgs.nixlore.dev>
In-Reply-To: <36930@nixpkgs.nixlore.dev>
References: <36930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36930#issuecomment-373128477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36930&attempt_id=03747495-fdb6-4b66-bf86-cf4a1abf4acb)

Attempted: qca-qt5

Partial log (click to expand)
```
shrinking /nix/store/ssldcfl31ifqga0i5x19bi0vvbhhzmmz-qca-qt5-2.1.3/lib/qca-qt5/crypto/libqca-logger.so
shrinking /nix/store/ssldcfl31ifqga0i5x19bi0vvbhhzmmz-qca-qt5-2.1.3/lib/qca-qt5/crypto/libqca-gnupg.so
shrinking /nix/store/ssldcfl31ifqga0i5x19bi0vvbhhzmmz-qca-qt5-2.1.3/lib/libqca-qt5.so.2.1.3
gzipping man pages under /nix/store/ssldcfl31ifqga0i5x19bi0vvbhhzmmz-qca-qt5-2.1.3/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ssldcfl31ifqga0i5x19bi0vvbhhzmmz-qca-qt5-2.1.3/lib  /nix/store/ssldcfl31ifqga0i5x19bi0vvbhhzmmz-qca-qt5-2.1.3/bin
patching script interpreter paths in /nix/store/ssldcfl31ifqga0i5x19bi0vvbhhzmmz-qca-qt5-2.1.3
checking for references to /build in /nix/store/ssldcfl31ifqga0i5x19bi0vvbhhzmmz-qca-qt5-2.1.3...
postPatchMkspecs
/nix/store/ssldcfl31ifqga0i5x19bi0vvbhhzmmz-qca-qt5-2.1.3
```
