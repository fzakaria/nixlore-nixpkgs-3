From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libimagequant: 2.12.1 -> 2.12.2
Date: Fri, 09 Nov 2018 21:52:15 +0000
Message-ID: <50073.c437506431@nixpkgs.nixlore.dev>
In-Reply-To: <50073@nixpkgs.nixlore.dev>
References: <50073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50073#issuecomment-437506431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50073&attempt_id=2fe919b0-09db-42ce-be1e-5b073d3da9f3)

Attempted: libimagequant

Partial log (click to expand)
```
install -m 644 libimagequant.0.dylib /nix/store/m6l5mmwkrpajffnly31g5929m7yd9hld-libimagequant-2.12.2/lib/libimagequant.0.dylib
ln -sf libimagequant.0.dylib /nix/store/m6l5mmwkrpajffnly31g5929m7yd9hld-libimagequant-2.12.2/lib/libimagequant.dylib
install -m 644 imagequant.pc /nix/store/m6l5mmwkrpajffnly31g5929m7yd9hld-libimagequant-2.12.2/lib/pkgconfig/imagequant.pc
install -m 644 libimagequant.h /nix/store/m6l5mmwkrpajffnly31g5929m7yd9hld-libimagequant-2.12.2/include/libimagequant.h
install_name_tool -id /nix/store/m6l5mmwkrpajffnly31g5929m7yd9hld-libimagequant-2.12.2/lib/libimagequant.0.dylib /nix/store/m6l5mmwkrpajffnly31g5929m7yd9hld-libimagequant-2.12.2/lib/libimagequant.0.dylib
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/m6l5mmwkrpajffnly31g5929m7yd9hld-libimagequant-2.12.2/lib
patching script interpreter paths in /nix/store/m6l5mmwkrpajffnly31g5929m7yd9hld-libimagequant-2.12.2
/nix/store/m6l5mmwkrpajffnly31g5929m7yd9hld-libimagequant-2.12.2
```
