From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix qca-qt5 build on darwin
Date: Wed, 14 Mar 2018 18:28:19 +0000
Message-ID: <36930.c373127867@nixpkgs.nixlore.dev>
In-Reply-To: <36930@nixpkgs.nixlore.dev>
References: <36930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36930#issuecomment-373127867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36930&attempt_id=c7c81c0f-2a1d-4f72-951d-7fbf54e69b5e)

Attempted: qca-qt5

Partial log (click to expand)
```
/nix/store/f7bziiq46bcmlrrlbb655xqq32wb5738-qca-qt5-2.1.3/lib/qca-qt5/crypto/libqca-gnupg.dylib: fixing dylib
/nix/store/f7bziiq46bcmlrrlbb655xqq32wb5738-qca-qt5-2.1.3/lib/qca-qt5/crypto/libqca-logger.dylib: fixing dylib
/nix/store/f7bziiq46bcmlrrlbb655xqq32wb5738-qca-qt5-2.1.3/lib/qca-qt5/crypto/libqca-ossl.dylib: fixing dylib
/nix/store/f7bziiq46bcmlrrlbb655xqq32wb5738-qca-qt5-2.1.3/lib/qca-qt5/crypto/libqca-softstore.dylib: fixing dylib
/nix/store/f7bziiq46bcmlrrlbb655xqq32wb5738-qca-qt5-2.1.3/lib/qca-qt5/crypto/libqca-gnupg.dylib: fixing dylib
/nix/store/f7bziiq46bcmlrrlbb655xqq32wb5738-qca-qt5-2.1.3/lib/qca-qt5/crypto/libqca-logger.dylib: fixing dylib
/nix/store/f7bziiq46bcmlrrlbb655xqq32wb5738-qca-qt5-2.1.3/lib/qca-qt5/crypto/libqca-ossl.dylib: fixing dylib
/nix/store/f7bziiq46bcmlrrlbb655xqq32wb5738-qca-qt5-2.1.3/lib/qca-qt5/crypto/libqca-softstore.dylib: fixing dylib
postPatchMkspecs
/nix/store/f7bziiq46bcmlrrlbb655xqq32wb5738-qca-qt5-2.1.3
```
