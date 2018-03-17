From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_gfx: 2.0.25 -> 2.0.26
Date: Sat, 17 Mar 2018 07:51:43 +0000
Message-ID: <37228.c373901939@nixpkgs.nixlore.dev>
In-Reply-To: <37228@nixpkgs.nixlore.dev>
References: <37228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37228#issuecomment-373901939
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37228&attempt_id=25c58f00-92f5-405b-a590-d6cc14278520)

Attempted: SDL_gfx

Partial log (click to expand)
```
 /nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/install -c -m 644 SDL_gfx.pc '/nix/store/vysqmmppz74sai32y33ag96i80j6knn6-SDL_gfx-2.0.26/lib/pkgconfig'
make[1]: Leaving directory '/tmp/nix-build-SDL_gfx-2.0.26.drv-0/SDL_gfx-2.0.26'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vysqmmppz74sai32y33ag96i80j6knn6-SDL_gfx-2.0.26
shrinking /nix/store/vysqmmppz74sai32y33ag96i80j6knn6-SDL_gfx-2.0.26/lib/libSDL_gfx.so.15.9.1
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vysqmmppz74sai32y33ag96i80j6knn6-SDL_gfx-2.0.26/lib 
patching script interpreter paths in /nix/store/vysqmmppz74sai32y33ag96i80j6knn6-SDL_gfx-2.0.26
checking for references to /tmp/nix-build-SDL_gfx-2.0.26.drv-0 in /nix/store/vysqmmppz74sai32y33ag96i80j6knn6-SDL_gfx-2.0.26...
/nix/store/vysqmmppz74sai32y33ag96i80j6knn6-SDL_gfx-2.0.26
```
