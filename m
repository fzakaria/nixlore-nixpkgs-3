From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencascade: 0.17.2 -> 0.18.3
Date: Tue, 20 Nov 2018 22:06:44 +0000
Message-ID: <50667.c440446498@nixpkgs.nixlore.dev>
In-Reply-To: <50667@nixpkgs.nixlore.dev>
References: <50667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50667#issuecomment-440446498
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50667&attempt_id=5209811c-0a06-48a0-bab8-e3c6c504a6de)

Attempted: freecad

Partial log (click to expand)
```
shrinking /nix/store/3a9r6jabb94yd4k6b9mi6dyy7gfv2lg9-opencascade-oce-0.18.3/lib/libTKG3d.so.11.0.0
shrinking /nix/store/3a9r6jabb94yd4k6b9mi6dyy7gfv2lg9-opencascade-oce-0.18.3/lib/libTKG2d.so.11.0.0
shrinking /nix/store/3a9r6jabb94yd4k6b9mi6dyy7gfv2lg9-opencascade-oce-0.18.3/lib/libTKMath.so.11.0.0
shrinking /nix/store/3a9r6jabb94yd4k6b9mi6dyy7gfv2lg9-opencascade-oce-0.18.3/lib/libTKernel.so.11.0.0
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3a9r6jabb94yd4k6b9mi6dyy7gfv2lg9-opencascade-oce-0.18.3/lib
patching script interpreter paths in /nix/store/3a9r6jabb94yd4k6b9mi6dyy7gfv2lg9-opencascade-oce-0.18.3
checking for references to /build in /nix/store/3a9r6jabb94yd4k6b9mi6dyy7gfv2lg9-opencascade-oce-0.18.3...
cannot build derivation '/nix/store/vxbyvg0bhviiac1qclva5mlhczdmzij4-freecad-0.17.drv': 1 dependencies couldn't be built
error: build of '/nix/store/vxbyvg0bhviiac1qclva5mlhczdmzij4-freecad-0.17.drv' failed
```
