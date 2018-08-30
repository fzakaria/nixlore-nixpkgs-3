From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.15.0 -> 1.16.0
Date: Thu, 30 Aug 2018 16:28:31 +0000
Message-ID: <45795.c417381712@nixpkgs.nixlore.dev>
In-Reply-To: <45795@nixpkgs.nixlore.dev>
References: <45795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45795#issuecomment-417381712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45795&attempt_id=746bfd46-d899-4276-94b5-a60d5d4c6ef6)

Attempted: wayland

Partial log (click to expand)
```
shrinking /nix/store/q6dxx22af29q1l0j7vfykqy6w33nrvcc-wayland-1.16.0/lib/libwayland-egl.so.1.0.0
shrinking /nix/store/q6dxx22af29q1l0j7vfykqy6w33nrvcc-wayland-1.16.0/lib/libwayland-server.so.0.1.0
shrinking /nix/store/q6dxx22af29q1l0j7vfykqy6w33nrvcc-wayland-1.16.0/lib/libwayland-client.so.0.3.0
shrinking /nix/store/q6dxx22af29q1l0j7vfykqy6w33nrvcc-wayland-1.16.0/lib/libwayland-cursor.so.0.0.0
shrinking /nix/store/q6dxx22af29q1l0j7vfykqy6w33nrvcc-wayland-1.16.0/bin/wayland-scanner
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q6dxx22af29q1l0j7vfykqy6w33nrvcc-wayland-1.16.0/lib  /nix/store/q6dxx22af29q1l0j7vfykqy6w33nrvcc-wayland-1.16.0/bin
patching script interpreter paths in /nix/store/q6dxx22af29q1l0j7vfykqy6w33nrvcc-wayland-1.16.0
checking for references to /build in /nix/store/q6dxx22af29q1l0j7vfykqy6w33nrvcc-wayland-1.16.0...
/nix/store/q6dxx22af29q1l0j7vfykqy6w33nrvcc-wayland-1.16.0
```
