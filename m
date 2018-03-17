From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_gfx: 2.0.25 -> 2.0.26
Date: Sat, 17 Mar 2018 07:52:18 +0000
Message-ID: <37228.c373901959@nixpkgs.nixlore.dev>
In-Reply-To: <37228@nixpkgs.nixlore.dev>
References: <37228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37228#issuecomment-373901959
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37228&attempt_id=1d4fa966-1f75-4347-8abd-f98d9f365b20)

Attempted: SDL_gfx

Partial log (click to expand)
```
 /nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/install -c -m 644 SDL_gfx.pc '/nix/store/fkdyqvyb2vzvsf0641hsvpika4d2g9hr-SDL_gfx-2.0.26/lib/pkgconfig'
make[1]: Leaving directory '/build/SDL_gfx-2.0.26'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fkdyqvyb2vzvsf0641hsvpika4d2g9hr-SDL_gfx-2.0.26
shrinking /nix/store/fkdyqvyb2vzvsf0641hsvpika4d2g9hr-SDL_gfx-2.0.26/lib/libSDL_gfx.so.15.9.1
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fkdyqvyb2vzvsf0641hsvpika4d2g9hr-SDL_gfx-2.0.26/lib
patching script interpreter paths in /nix/store/fkdyqvyb2vzvsf0641hsvpika4d2g9hr-SDL_gfx-2.0.26
checking for references to /build in /nix/store/fkdyqvyb2vzvsf0641hsvpika4d2g9hr-SDL_gfx-2.0.26...
/nix/store/fkdyqvyb2vzvsf0641hsvpika4d2g9hr-SDL_gfx-2.0.26
```
