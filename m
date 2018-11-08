From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_image: 2.0.3 -> 2.0.4
Date: Thu, 08 Nov 2018 21:33:33 +0000
Message-ID: <49946.c437163840@nixpkgs.nixlore.dev>
In-Reply-To: <49946@nixpkgs.nixlore.dev>
References: <49946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49946#issuecomment-437163840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49946&attempt_id=1d3fd13b-e2ab-43dc-b61b-d8f8a1fe89ca)

Attempted: SDL2_image

Partial log (click to expand)
```
 /nix/store/5s4072bfj6q40mhw5hgb8y4lbmgwrbga-coreutils-8.30/bin/install -c -m 644 SDL2_image.pc '/nix/store/galalnjzd2w186yd68szrg9zx5ga4xrn-SDL2_image-2.0.4/lib/pkgconfig'
make[1]: Leaving directory '/build/SDL2_image-2.0.4'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/galalnjzd2w186yd68szrg9zx5ga4xrn-SDL2_image-2.0.4
shrinking /nix/store/galalnjzd2w186yd68szrg9zx5ga4xrn-SDL2_image-2.0.4/lib/libSDL2_image-2.0.so.0.2.2
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/galalnjzd2w186yd68szrg9zx5ga4xrn-SDL2_image-2.0.4/lib
patching script interpreter paths in /nix/store/galalnjzd2w186yd68szrg9zx5ga4xrn-SDL2_image-2.0.4
checking for references to /build in /nix/store/galalnjzd2w186yd68szrg9zx5ga4xrn-SDL2_image-2.0.4...
/nix/store/galalnjzd2w186yd68szrg9zx5ga4xrn-SDL2_image-2.0.4
```
