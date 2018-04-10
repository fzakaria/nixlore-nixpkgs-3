From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.14.0 -> 1.15.0
Date: Tue, 10 Apr 2018 17:13:41 +0000
Message-ID: <38691.c380178355@nixpkgs.nixlore.dev>
In-Reply-To: <38691@nixpkgs.nixlore.dev>
References: <38691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38691#issuecomment-380178355
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38691&attempt_id=dd3b3d2c-8320-4fca-8ce1-c9fd43166ebd)

Attempted: wayland

Partial log (click to expand)
```
shrinking /nix/store/8r8h4zzp33cq9mr0k5808xj0rhyzz4s7-wayland-1.15.0/bin/wayland-scanner
shrinking /nix/store/8r8h4zzp33cq9mr0k5808xj0rhyzz4s7-wayland-1.15.0/lib/libwayland-egl.so.1.0.0
shrinking /nix/store/8r8h4zzp33cq9mr0k5808xj0rhyzz4s7-wayland-1.15.0/lib/libwayland-cursor.so.0.0.0
shrinking /nix/store/8r8h4zzp33cq9mr0k5808xj0rhyzz4s7-wayland-1.15.0/lib/libwayland-client.so.0.3.0
shrinking /nix/store/8r8h4zzp33cq9mr0k5808xj0rhyzz4s7-wayland-1.15.0/lib/libwayland-server.so.0.1.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8r8h4zzp33cq9mr0k5808xj0rhyzz4s7-wayland-1.15.0/lib  /nix/store/8r8h4zzp33cq9mr0k5808xj0rhyzz4s7-wayland-1.15.0/bin
patching script interpreter paths in /nix/store/8r8h4zzp33cq9mr0k5808xj0rhyzz4s7-wayland-1.15.0
checking for references to /build in /nix/store/8r8h4zzp33cq9mr0k5808xj0rhyzz4s7-wayland-1.15.0...
/nix/store/8r8h4zzp33cq9mr0k5808xj0rhyzz4s7-wayland-1.15.0
```
