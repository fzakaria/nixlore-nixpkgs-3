From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.14.0 -> 1.15.0
Date: Tue, 10 Apr 2018 20:04:41 +0000
Message-ID: <38691.c380229252@nixpkgs.nixlore.dev>
In-Reply-To: <38691@nixpkgs.nixlore.dev>
References: <38691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38691#issuecomment-380229252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38691&attempt_id=c8eae984-824a-4b8c-ba8c-fa587c2f519c)

Attempted: wayland

Partial log (click to expand)
```
shrinking /nix/store/1vxinj0qvbjk9594rn9fvb8fgs4k1g5f-wayland-1.15.0/lib/libwayland-server.so.0.1.0
shrinking /nix/store/1vxinj0qvbjk9594rn9fvb8fgs4k1g5f-wayland-1.15.0/lib/libwayland-client.so.0.3.0
shrinking /nix/store/1vxinj0qvbjk9594rn9fvb8fgs4k1g5f-wayland-1.15.0/lib/libwayland-cursor.so.0.0.0
shrinking /nix/store/1vxinj0qvbjk9594rn9fvb8fgs4k1g5f-wayland-1.15.0/lib/libwayland-egl.so.1.0.0
shrinking /nix/store/1vxinj0qvbjk9594rn9fvb8fgs4k1g5f-wayland-1.15.0/bin/wayland-scanner
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1vxinj0qvbjk9594rn9fvb8fgs4k1g5f-wayland-1.15.0/lib  /nix/store/1vxinj0qvbjk9594rn9fvb8fgs4k1g5f-wayland-1.15.0/bin
patching script interpreter paths in /nix/store/1vxinj0qvbjk9594rn9fvb8fgs4k1g5f-wayland-1.15.0
checking for references to /build in /nix/store/1vxinj0qvbjk9594rn9fvb8fgs4k1g5f-wayland-1.15.0...
/nix/store/1vxinj0qvbjk9594rn9fvb8fgs4k1g5f-wayland-1.15.0
```
