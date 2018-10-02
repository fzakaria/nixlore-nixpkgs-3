From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libimagequant: init at 2.12.1
Date: Tue, 02 Oct 2018 20:07:21 +0000
Message-ID: <47500.c426411918@nixpkgs.nixlore.dev>
In-Reply-To: <47500@nixpkgs.nixlore.dev>
References: <47500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47500#issuecomment-426411918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47500&attempt_id=ff6ac2ba-3055-4553-8f8d-56ed08ec8065)

Attempted: libimagequant

Partial log (click to expand)
```
install -m 644 libimagequant.0.dylib /nix/store/m8mxzfy22airyiq6wg7zl8wz619f78by-libimagequant-2.12.1/lib/libimagequant.0.dylib
ln -sf libimagequant.0.dylib /nix/store/m8mxzfy22airyiq6wg7zl8wz619f78by-libimagequant-2.12.1/lib/libimagequant.dylib
install -m 644 imagequant.pc /nix/store/m8mxzfy22airyiq6wg7zl8wz619f78by-libimagequant-2.12.1/lib/pkgconfig/imagequant.pc
install -m 644 libimagequant.h /nix/store/m8mxzfy22airyiq6wg7zl8wz619f78by-libimagequant-2.12.1/include/libimagequant.h
install_name_tool -id /nix/store/m8mxzfy22airyiq6wg7zl8wz619f78by-libimagequant-2.12.1/lib/libimagequant.0.dylib /nix/store/m8mxzfy22airyiq6wg7zl8wz619f78by-libimagequant-2.12.1/lib/libimagequant.0.dylib
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/m8mxzfy22airyiq6wg7zl8wz619f78by-libimagequant-2.12.1/lib
patching script interpreter paths in /nix/store/m8mxzfy22airyiq6wg7zl8wz619f78by-libimagequant-2.12.1
/nix/store/m8mxzfy22airyiq6wg7zl8wz619f78by-libimagequant-2.12.1
```
