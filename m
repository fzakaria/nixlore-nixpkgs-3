From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libimagequant: init at 2.12.1
Date: Wed, 03 Oct 2018 08:26:36 +0000
Message-ID: <47500.c426552943@nixpkgs.nixlore.dev>
In-Reply-To: <47500@nixpkgs.nixlore.dev>
References: <47500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47500#issuecomment-426552943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47500&attempt_id=b8e87719-c1f1-4224-b975-f85745a8ab35)

Attempted: libimagequant

Partial log (click to expand)
```
install -m 644 libimagequant.0.dylib /nix/store/2jhz3dnw3qldinm4y260lp9clmvffwp6-libimagequant-2.12.1/lib/libimagequant.0.dylib
ln -sf libimagequant.0.dylib /nix/store/2jhz3dnw3qldinm4y260lp9clmvffwp6-libimagequant-2.12.1/lib/libimagequant.dylib
install -m 644 imagequant.pc /nix/store/2jhz3dnw3qldinm4y260lp9clmvffwp6-libimagequant-2.12.1/lib/pkgconfig/imagequant.pc
install -m 644 libimagequant.h /nix/store/2jhz3dnw3qldinm4y260lp9clmvffwp6-libimagequant-2.12.1/include/libimagequant.h
install_name_tool -id /nix/store/2jhz3dnw3qldinm4y260lp9clmvffwp6-libimagequant-2.12.1/lib/libimagequant.0.dylib /nix/store/2jhz3dnw3qldinm4y260lp9clmvffwp6-libimagequant-2.12.1/lib/libimagequant.0.dylib
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2jhz3dnw3qldinm4y260lp9clmvffwp6-libimagequant-2.12.1/lib
patching script interpreter paths in /nix/store/2jhz3dnw3qldinm4y260lp9clmvffwp6-libimagequant-2.12.1
/nix/store/2jhz3dnw3qldinm4y260lp9clmvffwp6-libimagequant-2.12.1
```
