From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.31.0 -> 1.32.0
Date: Tue, 22 May 2018 22:32:10 +0000
Message-ID: <40943.c391161598@nixpkgs.nixlore.dev>
In-Reply-To: <40943@nixpkgs.nixlore.dev>
References: <40943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40943#issuecomment-391161598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40943&attempt_id=cadbb6c1-0365-48f5-b293-560f0e82676a)

Attempted: nghttp2

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dijqnm93i711w20k41a735dvfxpxw3jz-nghttp2-1.32.0-dev/lib
patching script interpreter paths in /nix/store/dijqnm93i711w20k41a735dvfxpxw3jz-nghttp2-1.32.0-dev
checking for references to /build in /nix/store/dijqnm93i711w20k41a735dvfxpxw3jz-nghttp2-1.32.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/hbbks12hhcv7v6lhc2wf9nbp3d9hg791-nghttp2-1.32.0-lib
shrinking /nix/store/hbbks12hhcv7v6lhc2wf9nbp3d9hg791-nghttp2-1.32.0-lib/lib/libnghttp2.so.14.16.2
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hbbks12hhcv7v6lhc2wf9nbp3d9hg791-nghttp2-1.32.0-lib/lib
patching script interpreter paths in /nix/store/hbbks12hhcv7v6lhc2wf9nbp3d9hg791-nghttp2-1.32.0-lib
checking for references to /build in /nix/store/hbbks12hhcv7v6lhc2wf9nbp3d9hg791-nghttp2-1.32.0-lib...
```
