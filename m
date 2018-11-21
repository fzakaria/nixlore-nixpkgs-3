From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-sdl2: 0.2.0 -> 0.3.1
Date: Wed, 21 Nov 2018 10:49:29 +0000
Message-ID: <50730.c440620356@nixpkgs.nixlore.dev>
In-Reply-To: <50730@nixpkgs.nixlore.dev>
References: <50730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50730#issuecomment-440620356
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50730&attempt_id=2436bb20-99cd-48dd-a01b-00b294534553)

Attempted: guile-sdl2

Partial log (click to expand)
```
 /nix/store/x005987xqwcb89w7103xnqr7y2m934fx-coreutils-8.30/bin/install -c -m 644  sdl2/bindings/image.go sdl2/bindings/ttf.go sdl2/bindings/mixer.go '/nix/store/h3a6fp2xqrmv1rc2cb5jqybn1bglxq1l-guile-sdl2-0.3.1/lib/guile/2.2/site-ccache/sdl2/bindings'
 /nix/store/x005987xqwcb89w7103xnqr7y2m934fx-coreutils-8.30/bin/install -c -m 644  sdl2.go '/nix/store/h3a6fp2xqrmv1rc2cb5jqybn1bglxq1l-guile-sdl2-0.3.1/lib/guile/2.2/site-ccache/.'
 /nix/store/x005987xqwcb89w7103xnqr7y2m934fx-coreutils-8.30/bin/mkdir -p '/nix/store/h3a6fp2xqrmv1rc2cb5jqybn1bglxq1l-guile-sdl2-0.3.1/lib/guile/2.2/site-ccache/sdl2'
 /nix/store/x005987xqwcb89w7103xnqr7y2m934fx-coreutils-8.30/bin/install -c -m 644  sdl2/config.go sdl2/bindings.go sdl2/clipboard.go sdl2/surface.go sdl2/render.go sdl2/video.go sdl2/events.go sdl2/image.go sdl2/ttf.go sdl2/mixer.go '/nix/store/h3a6fp2xqrmv1rc2cb5jqybn1bglxq1l-guile-sdl2-0.3.1/lib/guile/2.2/site-ccache/sdl2'
make[1]: Leaving directory '/private/tmp/nix-build-guile-sdl2-0.3.1.drv-0/guile-sdl2-0.3.1'
post-installation fixup
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/h3a6fp2xqrmv1rc2cb5jqybn1bglxq1l-guile-sdl2-0.3.1/lib
patching script interpreter paths in /nix/store/h3a6fp2xqrmv1rc2cb5jqybn1bglxq1l-guile-sdl2-0.3.1
/nix/store/h3a6fp2xqrmv1rc2cb5jqybn1bglxq1l-guile-sdl2-0.3.1
```
