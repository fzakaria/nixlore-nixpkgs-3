From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin: enable wayland
Date: Tue, 27 Nov 2018 08:48:03 +0000
Message-ID: <51098.c441975406@nixpkgs.nixlore.dev>
In-Reply-To: <51098@nixpkgs.nixlore.dev>
References: <51098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51098#issuecomment-441975406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51098&attempt_id=a4999412-4e22-4401-9edd-b1d466be04fc)

Attempted: dolphin

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/mhpi8ry5zv7iizylyd56axqxl4k4ba9a-dolphin-18.08.1/lib  /nix/store/mhpi8ry5zv7iizylyd56axqxl4k4ba9a-dolphin-18.08.1/bin
patching script interpreter paths in /nix/store/mhpi8ry5zv7iizylyd56axqxl4k4ba9a-dolphin-18.08.1
checking for references to /build in /nix/store/mhpi8ry5zv7iizylyd56axqxl4k4ba9a-dolphin-18.08.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/kw7blq99rf6q6v1srjyhv9rqzhcbxd49-dolphin-18.08.1-dev
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kw7blq99rf6q6v1srjyhv9rqzhcbxd49-dolphin-18.08.1-dev/lib
patching script interpreter paths in /nix/store/kw7blq99rf6q6v1srjyhv9rqzhcbxd49-dolphin-18.08.1-dev
checking for references to /build in /nix/store/kw7blq99rf6q6v1srjyhv9rqzhcbxd49-dolphin-18.08.1-dev...
postPatchMkspecs
postPatchMkspecs
```
