From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglvnd: set -Wno-error=array-bounds
Date: Sun, 13 May 2018 11:39:39 +0000
Message-ID: <40432.c388620536@nixpkgs.nixlore.dev>
In-Reply-To: <40432@nixpkgs.nixlore.dev>
References: <40432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40432#issuecomment-388620536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40432&attempt_id=3b522976-597b-47a5-9f0d-df469ee0635b)

Attempted: libglvnd

Partial log (click to expand)
```
shrinking /nix/store/87yi2jy9qmhvb85rzd5pm3vyvgpcriv4-libglvnd-1.0.0/lib/libGLESv2.so.2.0.0
strip is /nix/store/85wqgd5aj4g57g1fsrnmdbq4mf1kz957-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/87yi2jy9qmhvb85rzd5pm3vyvgpcriv4-libglvnd-1.0.0/lib
patching script interpreter paths in /nix/store/87yi2jy9qmhvb85rzd5pm3vyvgpcriv4-libglvnd-1.0.0
checking for references to /build in /nix/store/87yi2jy9qmhvb85rzd5pm3vyvgpcriv4-libglvnd-1.0.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/x0bi3y8xwqkm42vx3wm6fxs90k8x1bch-libglvnd-1.0.0-dev
strip is /nix/store/85wqgd5aj4g57g1fsrnmdbq4mf1kz957-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x0bi3y8xwqkm42vx3wm6fxs90k8x1bch-libglvnd-1.0.0-dev/lib
patching script interpreter paths in /nix/store/x0bi3y8xwqkm42vx3wm6fxs90k8x1bch-libglvnd-1.0.0-dev
checking for references to /build in /nix/store/x0bi3y8xwqkm42vx3wm6fxs90k8x1bch-libglvnd-1.0.0-dev...
```
