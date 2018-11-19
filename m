From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-sdl2: 0.2.0 -> 0.3.1
Date: Mon, 19 Nov 2018 15:34:41 +0000
Message-ID: <50730.c439934297@nixpkgs.nixlore.dev>
In-Reply-To: <50730@nixpkgs.nixlore.dev>
References: <50730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50730#issuecomment-439934297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50730&attempt_id=99dd1dba-8840-45b2-adf4-306e7cce2431)

Attempted: guile-sdl2

Partial log (click to expand)
```
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644  sdl2/bindings/image.go sdl2/bindings/ttf.go sdl2/bindings/mixer.go '/nix/store/qdy4qyallkrsij4d9ny0amdx3cy2nsbw-guile-sdl2-0.3.1/lib/guile/2.2/site-ccache/sdl2/bindings'
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644  sdl2.go '/nix/store/qdy4qyallkrsij4d9ny0amdx3cy2nsbw-guile-sdl2-0.3.1/lib/guile/2.2/site-ccache/.'
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/mkdir -p '/nix/store/qdy4qyallkrsij4d9ny0amdx3cy2nsbw-guile-sdl2-0.3.1/lib/guile/2.2/site-ccache/sdl2'
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644  sdl2/config.go sdl2/bindings.go sdl2/clipboard.go sdl2/surface.go sdl2/render.go sdl2/video.go sdl2/events.go sdl2/image.go sdl2/ttf.go sdl2/mixer.go '/nix/store/qdy4qyallkrsij4d9ny0amdx3cy2nsbw-guile-sdl2-0.3.1/lib/guile/2.2/site-ccache/sdl2'
make[1]: Leaving directory '/private/tmp/nix-build-guile-sdl2-0.3.1.drv-0/guile-sdl2-0.3.1'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qdy4qyallkrsij4d9ny0amdx3cy2nsbw-guile-sdl2-0.3.1/lib
patching script interpreter paths in /nix/store/qdy4qyallkrsij4d9ny0amdx3cy2nsbw-guile-sdl2-0.3.1
/nix/store/qdy4qyallkrsij4d9ny0amdx3cy2nsbw-guile-sdl2-0.3.1
```
