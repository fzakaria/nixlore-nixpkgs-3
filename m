From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 4.0.1 -> 4.0.2
Date: Fri, 11 May 2018 13:29:17 +0000
Message-ID: <40342.c388363623@nixpkgs.nixlore.dev>
In-Reply-To: <40342@nixpkgs.nixlore.dev>
References: <40342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40342#issuecomment-388363623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40342&attempt_id=521a12c1-f85d-44e0-af5b-6a4a62515cbe)

Attempted: krita

Partial log (click to expand)
```
shrinking /nix/store/frfrgq3pkda5hjpgjzm6bw9b1zp8c575-krita-4.0.2/lib/libkritatextlayout.so.16.0.0
shrinking /nix/store/frfrgq3pkda5hjpgjzm6bw9b1zp8c575-krita-4.0.2/lib/libkritatext.so.16.0.0
shrinking /nix/store/frfrgq3pkda5hjpgjzm6bw9b1zp8c575-krita-4.0.2/lib/libkritalibkra.so.16.0.0
shrinking /nix/store/frfrgq3pkda5hjpgjzm6bw9b1zp8c575-krita-4.0.2/lib/libkritalibpaintop.so.16.0.0
shrinking /nix/store/frfrgq3pkda5hjpgjzm6bw9b1zp8c575-krita-4.0.2/bin/krita
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/frfrgq3pkda5hjpgjzm6bw9b1zp8c575-krita-4.0.2/lib  /nix/store/frfrgq3pkda5hjpgjzm6bw9b1zp8c575-krita-4.0.2/bin
patching script interpreter paths in /nix/store/frfrgq3pkda5hjpgjzm6bw9b1zp8c575-krita-4.0.2
checking for references to /build in /nix/store/frfrgq3pkda5hjpgjzm6bw9b1zp8c575-krita-4.0.2...
postPatchMkspecs
```
