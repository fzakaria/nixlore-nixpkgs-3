From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Sdl2 and friends update
Date: Tue, 06 Mar 2018 19:56:41 +0000
Message-ID: <36389.c370907811@nixpkgs.nixlore.dev>
In-Reply-To: <36389@nixpkgs.nixlore.dev>
References: <36389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36389#issuecomment-370907811
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36389&attempt_id=2617c70f-6af5-4aee-80fa-fede42eeac6e)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ri2bv046qm9db08yw4b5vdjh5prx9025-SDL2_gfx-1.0.4
shrinking /nix/store/ri2bv046qm9db08yw4b5vdjh5prx9025-SDL2_gfx-1.0.4/lib/libSDL2_gfx-1.0.so.0.0.2
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ri2bv046qm9db08yw4b5vdjh5prx9025-SDL2_gfx-1.0.4/lib
patching script interpreter paths in /nix/store/ri2bv046qm9db08yw4b5vdjh5prx9025-SDL2_gfx-1.0.4
checking for references to /build in /nix/store/ri2bv046qm9db08yw4b5vdjh5prx9025-SDL2_gfx-1.0.4...
/nix/store/cjkg0shp0qgmz22ln8y7qc6wyk903dq8-SDL2-2.0.8
/nix/store/ri2bv046qm9db08yw4b5vdjh5prx9025-SDL2_gfx-1.0.4
/nix/store/31cl8hzck2s7nkp05sb3zjjimkzyh4p8-SDL2_image-2.0.3
```
