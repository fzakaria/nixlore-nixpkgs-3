From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 3.4.3 -> 3.4.4 (bugfix)
Date: Wed, 01 Aug 2018 13:14:24 +0000
Message-ID: <44267.c409570181@nixpkgs.nixlore.dev>
In-Reply-To: <44267@nixpkgs.nixlore.dev>
References: <44267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44267#issuecomment-409570181
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44267&attempt_id=e3349f99-32e5-4e43-9bd9-8d7b6e2d8834)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l7fz530hjkm51ig3d4nphacdp2y087w7-mpv-0.29.0
shrinking /nix/store/l7fz530hjkm51ig3d4nphacdp2y087w7-mpv-0.29.0/lib/libmpv.so.1.101.0
shrinking /nix/store/l7fz530hjkm51ig3d4nphacdp2y087w7-mpv-0.29.0/bin/.mpv-wrapped
gzipping man pages under /nix/store/l7fz530hjkm51ig3d4nphacdp2y087w7-mpv-0.29.0/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l7fz530hjkm51ig3d4nphacdp2y087w7-mpv-0.29.0/lib  /nix/store/l7fz530hjkm51ig3d4nphacdp2y087w7-mpv-0.29.0/bin
patching script interpreter paths in /nix/store/l7fz530hjkm51ig3d4nphacdp2y087w7-mpv-0.29.0
checking for references to /build in /nix/store/l7fz530hjkm51ig3d4nphacdp2y087w7-mpv-0.29.0...
/nix/store/l7fz530hjkm51ig3d4nphacdp2y087w7-mpv-0.29.0
```
