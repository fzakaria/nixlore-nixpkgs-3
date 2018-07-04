From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: 0.46.1 -> 0.47.0
Date: Wed, 04 Jul 2018 06:15:30 +0000
Message-ID: <42994.c402374493@nixpkgs.nixlore.dev>
In-Reply-To: <42994@nixpkgs.nixlore.dev>
References: <42994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42994#issuecomment-402374493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42994&attempt_id=18dbd9e0-ef4e-41cb-83d3-9a08cfdffa8f)

Attempted: meson

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/r959bxd7pgfd9crp3fagw4x6j6pl105l-meson-0.47.0/lib  /nix/store/r959bxd7pgfd9crp3fagw4x6j6pl105l-meson-0.47.0/bin
patching script interpreter paths in /nix/store/r959bxd7pgfd9crp3fagw4x6j6pl105l-meson-0.47.0
checking for references to /build in /nix/store/r959bxd7pgfd9crp3fagw4x6j6pl105l-meson-0.47.0...
wrapping `/nix/store/r959bxd7pgfd9crp3fagw4x6j6pl105l-meson-0.47.0/bin/wraptool'...
wrapping `/nix/store/r959bxd7pgfd9crp3fagw4x6j6pl105l-meson-0.47.0/bin/mesonconf'...
wrapping `/nix/store/r959bxd7pgfd9crp3fagw4x6j6pl105l-meson-0.47.0/bin/mesontest'...
wrapping `/nix/store/r959bxd7pgfd9crp3fagw4x6j6pl105l-meson-0.47.0/bin/mesonintrospect'...
wrapping `/nix/store/r959bxd7pgfd9crp3fagw4x6j6pl105l-meson-0.47.0/bin/meson'...
/nix/store/r959bxd7pgfd9crp3fagw4x6j6pl105l-meson-0.47.0/bin /build/meson-0.47.0
/build/meson-0.47.0
```
