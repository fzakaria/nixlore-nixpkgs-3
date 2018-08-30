From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.15.0 -> 1.16.0
Date: Thu, 30 Aug 2018 16:29:20 +0000
Message-ID: <45795.c417381959@nixpkgs.nixlore.dev>
In-Reply-To: <45795@nixpkgs.nixlore.dev>
References: <45795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45795#issuecomment-417381959
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45795&attempt_id=bffb44e7-941e-4376-9058-e6f87eed7797)

Attempted: wayland

Partial log (click to expand)
```
shrinking /nix/store/jym3c7h2v2i8vk4n2fd87nk1xcj7srjq-wayland-1.16.0/bin/wayland-scanner
shrinking /nix/store/jym3c7h2v2i8vk4n2fd87nk1xcj7srjq-wayland-1.16.0/lib/libwayland-egl.so.1.0.0
shrinking /nix/store/jym3c7h2v2i8vk4n2fd87nk1xcj7srjq-wayland-1.16.0/lib/libwayland-cursor.so.0.0.0
shrinking /nix/store/jym3c7h2v2i8vk4n2fd87nk1xcj7srjq-wayland-1.16.0/lib/libwayland-client.so.0.3.0
shrinking /nix/store/jym3c7h2v2i8vk4n2fd87nk1xcj7srjq-wayland-1.16.0/lib/libwayland-server.so.0.1.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jym3c7h2v2i8vk4n2fd87nk1xcj7srjq-wayland-1.16.0/lib  /nix/store/jym3c7h2v2i8vk4n2fd87nk1xcj7srjq-wayland-1.16.0/bin
patching script interpreter paths in /nix/store/jym3c7h2v2i8vk4n2fd87nk1xcj7srjq-wayland-1.16.0
checking for references to /build in /nix/store/jym3c7h2v2i8vk4n2fd87nk1xcj7srjq-wayland-1.16.0...
/nix/store/jym3c7h2v2i8vk4n2fd87nk1xcj7srjq-wayland-1.16.0
```
