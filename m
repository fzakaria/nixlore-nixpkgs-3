From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: 0.8.3 -> 0.9.0
Date: Mon, 21 May 2018 20:35:26 +0000
Message-ID: <40890.c390774376@nixpkgs.nixlore.dev>
In-Reply-To: <40890@nixpkgs.nixlore.dev>
References: <40890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40890#issuecomment-390774376
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40890&attempt_id=f20c5934-5964-4a1a-b881-025002cb4c2f)

Attempted: restic

Partial log (click to expand)
```
shrinking /nix/store/r2s9ys87d7jpjs0y87ijpdzwar0x2jif-restic-0.9.0-bin/bin/restic
cannot find section .dynamic
gzipping man pages under /nix/store/r2s9ys87d7jpjs0y87ijpdzwar0x2jif-restic-0.9.0-bin/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r2s9ys87d7jpjs0y87ijpdzwar0x2jif-restic-0.9.0-bin/bin
patching script interpreter paths in /nix/store/r2s9ys87d7jpjs0y87ijpdzwar0x2jif-restic-0.9.0-bin
checking for references to /build in /nix/store/r2s9ys87d7jpjs0y87ijpdzwar0x2jif-restic-0.9.0-bin...
cannot find section .dynamic
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
/nix/store/r2s9ys87d7jpjs0y87ijpdzwar0x2jif-restic-0.9.0-bin
```
