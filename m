From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-wm: init at 1.9.32
Date: Mon, 15 Oct 2018 14:11:13 +0000
Message-ID: <48465.c429867859@nixpkgs.nixlore.dev>
In-Reply-To: <48465@nixpkgs.nixlore.dev>
References: <48465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48465#issuecomment-429867859
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48465&attempt_id=ba4743a8-c553-4880-8877-20f9c6f0a78c)

Attempted: deepin.deepin-wm

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zy3h0m6a6bky8sxjpibrz3m63xhicjx9-deepin-wm-1.9.32
shrinking /nix/store/zy3h0m6a6bky8sxjpibrz3m63xhicjx9-deepin-wm-1.9.32/bin/deepin-wm
shrinking /nix/store/zy3h0m6a6bky8sxjpibrz3m63xhicjx9-deepin-wm-1.9.32/lib/deepin-wm/plugins/libgala-zoom.so
shrinking /nix/store/zy3h0m6a6bky8sxjpibrz3m63xhicjx9-deepin-wm-1.9.32/lib/libdeepin-wm.so.0.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zy3h0m6a6bky8sxjpibrz3m63xhicjx9-deepin-wm-1.9.32/lib  /nix/store/zy3h0m6a6bky8sxjpibrz3m63xhicjx9-deepin-wm-1.9.32/bin
patching script interpreter paths in /nix/store/zy3h0m6a6bky8sxjpibrz3m63xhicjx9-deepin-wm-1.9.32
checking for references to /build in /nix/store/zy3h0m6a6bky8sxjpibrz3m63xhicjx9-deepin-wm-1.9.32...
/nix/store/zy3h0m6a6bky8sxjpibrz3m63xhicjx9-deepin-wm-1.9.32
```
