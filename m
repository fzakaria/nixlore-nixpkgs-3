From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfml: 2.4.2 -> 2.5.0
Date: Fri, 11 May 2018 07:39:50 +0000
Message-ID: <40324.c388286798@nixpkgs.nixlore.dev>
In-Reply-To: <40324@nixpkgs.nixlore.dev>
References: <40324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40324#issuecomment-388286798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40324&attempt_id=841afb23-f32f-45a6-8783-cbc3d90adbaa)

Attempted: sfml

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/j708rilms5fpihj454xv4m8yph07v3y5-sfml-2.5.0
shrinking /nix/store/j708rilms5fpihj454xv4m8yph07v3y5-sfml-2.5.0/lib/libsfml-system.so.2.5.0
shrinking /nix/store/j708rilms5fpihj454xv4m8yph07v3y5-sfml-2.5.0/lib/libsfml-window.so.2.5.0
shrinking /nix/store/j708rilms5fpihj454xv4m8yph07v3y5-sfml-2.5.0/lib/libsfml-network.so.2.5.0
shrinking /nix/store/j708rilms5fpihj454xv4m8yph07v3y5-sfml-2.5.0/lib/libsfml-graphics.so.2.5.0
shrinking /nix/store/j708rilms5fpihj454xv4m8yph07v3y5-sfml-2.5.0/lib/libsfml-audio.so.2.5.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j708rilms5fpihj454xv4m8yph07v3y5-sfml-2.5.0/lib
patching script interpreter paths in /nix/store/j708rilms5fpihj454xv4m8yph07v3y5-sfml-2.5.0
checking for references to /build in /nix/store/j708rilms5fpihj454xv4m8yph07v3y5-sfml-2.5.0...
```
