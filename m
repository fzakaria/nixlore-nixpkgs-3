From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nvidia-texture-tools: 2.1.0 -> 2.1.1
Date: Sat, 26 May 2018 19:16:57 +0000
Message-ID: <41109.c392282599@nixpkgs.nixlore.dev>
In-Reply-To: <41109@nixpkgs.nixlore.dev>
References: <41109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41109#issuecomment-392282599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41109&attempt_id=4e573ffc-d903-4beb-9570-85780c2b4b21)

Attempted: nvidia-texture-tools

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9rhhnnym0ygw7s376661ra5vww98aby2-nvidia-texture-tools-2.1.1-lib
shrinking /nix/store/9rhhnnym0ygw7s376661ra5vww98aby2-nvidia-texture-tools-2.1.1-lib/lib/libnvcore.so
shrinking /nix/store/9rhhnnym0ygw7s376661ra5vww98aby2-nvidia-texture-tools-2.1.1-lib/lib/libnvmath.so
shrinking /nix/store/9rhhnnym0ygw7s376661ra5vww98aby2-nvidia-texture-tools-2.1.1-lib/lib/libnvimage.so
shrinking /nix/store/9rhhnnym0ygw7s376661ra5vww98aby2-nvidia-texture-tools-2.1.1-lib/lib/libnvtt.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9rhhnnym0ygw7s376661ra5vww98aby2-nvidia-texture-tools-2.1.1-lib/lib
patching script interpreter paths in /nix/store/9rhhnnym0ygw7s376661ra5vww98aby2-nvidia-texture-tools-2.1.1-lib
checking for references to /build in /nix/store/9rhhnnym0ygw7s376661ra5vww98aby2-nvidia-texture-tools-2.1.1-lib...
/nix/store/r52jqx1ihfahq71xbj1v0baxcv1jicx3-nvidia-texture-tools-2.1.1
```
