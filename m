From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtkeychain: Fixes Qt4 build.
Date: Wed, 05 Sep 2018 03:56:01 +0000
Message-ID: <46085.c418591585@nixpkgs.nixlore.dev>
In-Reply-To: <46085@nixpkgs.nixlore.dev>
References: <46085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46085#issuecomment-418591585
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46085&attempt_id=95e3a17c-f979-43ee-aa9e-51fef4e721da)

Attempted: qtkeychain

Partial log (click to expand)
```
-- Installing: /nix/store/bkk9h3fld5pjlk2zd9v1bzsj9j459z8z-qtkeychain-qt4-0.9.1/lib/cmake/QtKeychain/QtKeychainConfigVersion.cmake
glibPreFixupPhase
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bkk9h3fld5pjlk2zd9v1bzsj9j459z8z-qtkeychain-qt4-0.9.1/lib
patching script interpreter paths in /nix/store/bkk9h3fld5pjlk2zd9v1bzsj9j459z8z-qtkeychain-qt4-0.9.1
/nix/store/bkk9h3fld5pjlk2zd9v1bzsj9j459z8z-qtkeychain-qt4-0.9.1/lib/libqtkeychain.0.9.1.dylib: fixing dylib
/nix/store/bkk9h3fld5pjlk2zd9v1bzsj9j459z8z-qtkeychain-qt4-0.9.1/lib/libqtkeychain.0.9.1.dylib: fixing dylib
/nix/store/bkk9h3fld5pjlk2zd9v1bzsj9j459z8z-qtkeychain-qt4-0.9.1/lib/libqtkeychain.0.9.1.dylib: fixing dylib
/nix/store/bkk9h3fld5pjlk2zd9v1bzsj9j459z8z-qtkeychain-qt4-0.9.1
```
