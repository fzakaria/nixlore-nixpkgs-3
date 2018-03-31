From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglvnd: patch from upstream for libdl
Date: Sat, 31 Mar 2018 04:46:15 +0000
Message-ID: <38170.c377665838@nixpkgs.nixlore.dev>
In-Reply-To: <38170@nixpkgs.nixlore.dev>
References: <38170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38170#issuecomment-377665838
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38170&attempt_id=104c3ef0-65ac-465b-8b15-da6762205b2b)

Attempted: libglvnd

Partial log (click to expand)
```
shrinking /nix/store/8mmr9wr9nc4qdqifdsg96b67va0da03h-libglvnd-1.0.0/lib/libGLESv2.so.2.0.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8mmr9wr9nc4qdqifdsg96b67va0da03h-libglvnd-1.0.0/lib
patching script interpreter paths in /nix/store/8mmr9wr9nc4qdqifdsg96b67va0da03h-libglvnd-1.0.0
checking for references to /build in /nix/store/8mmr9wr9nc4qdqifdsg96b67va0da03h-libglvnd-1.0.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/lghzc3szdhlx1b1jdg118c2gx4wickyi-libglvnd-1.0.0-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lghzc3szdhlx1b1jdg118c2gx4wickyi-libglvnd-1.0.0-dev/lib
patching script interpreter paths in /nix/store/lghzc3szdhlx1b1jdg118c2gx4wickyi-libglvnd-1.0.0-dev
checking for references to /build in /nix/store/lghzc3szdhlx1b1jdg118c2gx4wickyi-libglvnd-1.0.0-dev...
```
