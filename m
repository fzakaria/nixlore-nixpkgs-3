From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utf8proc: 2.1.0 -> 2.1.1
Date: Mon, 30 Apr 2018 17:04:46 +0000
Message-ID: <39729.c385462673@nixpkgs.nixlore.dev>
In-Reply-To: <39729@nixpkgs.nixlore.dev>
References: <39729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39729#issuecomment-385462673
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39729&attempt_id=cafacbfa-7880-4a0b-92f9-3453cb0eb4f8)

Attempted: utf8proc

Partial log (click to expand)
```
install -m 644 utf8proc.h /nix/store/k91qx5kmjiymk4srbd9r0x58277gkw1h-utf8proc-2.1.1/include
mkdir -m 755 -p /nix/store/k91qx5kmjiymk4srbd9r0x58277gkw1h-utf8proc-2.1.1/lib
install -m 644 libutf8proc.a /nix/store/k91qx5kmjiymk4srbd9r0x58277gkw1h-utf8proc-2.1.1/lib
install -m 755 libutf8proc.2.dylib /nix/store/k91qx5kmjiymk4srbd9r0x58277gkw1h-utf8proc-2.1.1/lib
ln -f -s libutf8proc.2.dylib /nix/store/k91qx5kmjiymk4srbd9r0x58277gkw1h-utf8proc-2.1.1/lib/libutf8proc.dylib
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k91qx5kmjiymk4srbd9r0x58277gkw1h-utf8proc-2.1.1/lib
patching script interpreter paths in /nix/store/k91qx5kmjiymk4srbd9r0x58277gkw1h-utf8proc-2.1.1
/nix/store/k91qx5kmjiymk4srbd9r0x58277gkw1h-utf8proc-2.1.1
```
