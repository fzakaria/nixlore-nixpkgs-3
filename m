From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: add lcms2 support
Date: Tue, 31 Jul 2018 23:17:47 +0000
Message-ID: <44243.c409398422@nixpkgs.nixlore.dev>
In-Reply-To: <44243@nixpkgs.nixlore.dev>
References: <44243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44243#issuecomment-409398422
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44243&attempt_id=dc7dc0c3-da46-4e55-b503-4b472d2269e3)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8p08pd9piw8s3w9g7vklw5imq6952nnw-mpv-0.29.0
shrinking /nix/store/8p08pd9piw8s3w9g7vklw5imq6952nnw-mpv-0.29.0/lib/libmpv.so.1.101.0
shrinking /nix/store/8p08pd9piw8s3w9g7vklw5imq6952nnw-mpv-0.29.0/bin/.mpv-wrapped
gzipping man pages under /nix/store/8p08pd9piw8s3w9g7vklw5imq6952nnw-mpv-0.29.0/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8p08pd9piw8s3w9g7vklw5imq6952nnw-mpv-0.29.0/lib  /nix/store/8p08pd9piw8s3w9g7vklw5imq6952nnw-mpv-0.29.0/bin
patching script interpreter paths in /nix/store/8p08pd9piw8s3w9g7vklw5imq6952nnw-mpv-0.29.0
checking for references to /build in /nix/store/8p08pd9piw8s3w9g7vklw5imq6952nnw-mpv-0.29.0...
/nix/store/8p08pd9piw8s3w9g7vklw5imq6952nnw-mpv-0.29.0
```
