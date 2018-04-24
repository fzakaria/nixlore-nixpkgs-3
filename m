From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcmanfm: 1.2.5 -> 1.3.0
Date: Tue, 24 Apr 2018 17:30:33 +0000
Message-ID: <39412.c384015676@nixpkgs.nixlore.dev>
In-Reply-To: <39412@nixpkgs.nixlore.dev>
References: <39412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39412#issuecomment-384015676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39412&attempt_id=80b945f5-b867-486d-822a-f422eaa122c7)

Attempted: pcmanfm

Partial log (click to expand)
```
hicolorPreFixupPhase
post-installation fixup
Wrapping program /nix/store/z37gyw9vskaby2caizkzghjd7ikafv64-pcmanfm-1.3.0/bin/pcmanfm
shrinking RPATHs of ELF executables and libraries in /nix/store/z37gyw9vskaby2caizkzghjd7ikafv64-pcmanfm-1.3.0
shrinking /nix/store/z37gyw9vskaby2caizkzghjd7ikafv64-pcmanfm-1.3.0/bin/.pcmanfm-wrapped
gzipping man pages under /nix/store/z37gyw9vskaby2caizkzghjd7ikafv64-pcmanfm-1.3.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z37gyw9vskaby2caizkzghjd7ikafv64-pcmanfm-1.3.0/lib  /nix/store/z37gyw9vskaby2caizkzghjd7ikafv64-pcmanfm-1.3.0/bin
patching script interpreter paths in /nix/store/z37gyw9vskaby2caizkzghjd7ikafv64-pcmanfm-1.3.0
checking for references to /build in /nix/store/z37gyw9vskaby2caizkzghjd7ikafv64-pcmanfm-1.3.0...
```
