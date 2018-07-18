From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptex: 2.1.33 -> 2.3.0
Date: Wed, 18 Jul 2018 15:30:49 +0000
Message-ID: <43739.c405973228@nixpkgs.nixlore.dev>
In-Reply-To: <43739@nixpkgs.nixlore.dev>
References: <43739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43739#issuecomment-405973228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43739&attempt_id=6a5fd941-ad76-47de-9876-f765315f0d79)

Attempted: ptex

Partial log (click to expand)
```
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/pzg01b9llkr61yw48d4f2mxw72j1b1rw-ptex-2.3.0
checking for references to /build in /nix/store/pzg01b9llkr61yw48d4f2mxw72j1b1rw-ptex-2.3.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/gsz0n08bcwv24yd1f5vjhx2dqkk0fnw5-ptex-2.3.0-lib
shrinking /nix/store/gsz0n08bcwv24yd1f5vjhx2dqkk0fnw5-ptex-2.3.0-lib/lib/libPtex.so
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gsz0n08bcwv24yd1f5vjhx2dqkk0fnw5-ptex-2.3.0-lib/lib
patching script interpreter paths in /nix/store/gsz0n08bcwv24yd1f5vjhx2dqkk0fnw5-ptex-2.3.0-lib
checking for references to /build in /nix/store/gsz0n08bcwv24yd1f5vjhx2dqkk0fnw5-ptex-2.3.0-lib...
/nix/store/b9mmcadvb1k5y5980798arx47h265sg2-ptex-2.3.0-bin
```
