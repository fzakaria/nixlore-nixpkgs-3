From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nim: 0.17.2 -> 0.18.0
Date: Sun, 20 May 2018 11:35:26 +0000
Message-ID: <40556.c390474549@nixpkgs.nixlore.dev>
In-Reply-To: <40556@nixpkgs.nixlore.dev>
References: <40556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40556#issuecomment-390474549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40556&attempt_id=17b25837-f307-40c9-8e6d-97fd31fc2976)

Attempted: nim

Partial log (click to expand)
```
shrinking /nix/store/vdcvhy1r527z07l0psnhal0gimffyic7-nim-0.18.0/bin/nimble
shrinking /nix/store/vdcvhy1r527z07l0psnhal0gimffyic7-nim-0.18.0/bin/.nim-wrapped
shrinking /nix/store/vdcvhy1r527z07l0psnhal0gimffyic7-nim-0.18.0/bin/nimgrep
shrinking /nix/store/vdcvhy1r527z07l0psnhal0gimffyic7-nim-0.18.0/bin/koch
shrinking /nix/store/vdcvhy1r527z07l0psnhal0gimffyic7-nim-0.18.0/lib/libnimrtl.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vdcvhy1r527z07l0psnhal0gimffyic7-nim-0.18.0/lib  /nix/store/vdcvhy1r527z07l0psnhal0gimffyic7-nim-0.18.0/bin
patching script interpreter paths in /nix/store/vdcvhy1r527z07l0psnhal0gimffyic7-nim-0.18.0
checking for references to /build in /nix/store/vdcvhy1r527z07l0psnhal0gimffyic7-nim-0.18.0...
/nix/store/vdcvhy1r527z07l0psnhal0gimffyic7-nim-0.18.0
```
