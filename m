From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL: propagate X11 libs even when building statically against them on Darwin
Date: Thu, 08 Mar 2018 15:31:17 +0000
Message-ID: <36514.c371522283@nixpkgs.nixlore.dev>
In-Reply-To: <36514@nixpkgs.nixlore.dev>
References: <36514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36514#issuecomment-371522283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36514&attempt_id=fe408de7-2db5-4cec-b81f-08d4d2f5ac20)

Partial log (click to expand)
```
/nix/store/ikcdk6s24zccg5gdav1f3bhyig5hr6l5-SDL_mixer-1.2.12/lib/libSDL_mixer-1.2.0.dylib: fixing dylib
/nix/store/ikcdk6s24zccg5gdav1f3bhyig5hr6l5-SDL_mixer-1.2.12/lib/libSDL_mixer-1.2.0.dylib: fixing dylib
/nix/store/ikcdk6s24zccg5gdav1f3bhyig5hr6l5-SDL_mixer-1.2.12/lib/libSDL_mixer-1.2.0.dylib: fixing dylib
/nix/store/ikcdk6s24zccg5gdav1f3bhyig5hr6l5-SDL_mixer-1.2.12/lib/libSDL_mixer-1.2.0.dylib: fixing dylib
/nix/store/ikcdk6s24zccg5gdav1f3bhyig5hr6l5-SDL_mixer-1.2.12/lib/libSDL_mixer-1.2.0.dylib: fixing dylib
/nix/store/ikcdk6s24zccg5gdav1f3bhyig5hr6l5-SDL_mixer-1.2.12/lib/libSDL_mixer-1.2.0.dylib: fixing dylib
/nix/store/kclmnd47ckm9clbz1lffk1hsjhclwydh-SDL-1.2.15
/nix/store/vvpn16bak4j94vr35lf90fqbf5iywllz-SDL_image-1.2.12
/nix/store/h552r695gmb7xa6y17gqq8lcc0p3ay3p-SDL_ttf-2.0.11
/nix/store/ikcdk6s24zccg5gdav1f3bhyig5hr6l5-SDL_mixer-1.2.12
```
