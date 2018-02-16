From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slic3r-prusa3d: use system version for eigen and glew
Date: Fri, 16 Feb 2018 21:47:41 +0000
Message-ID: <35058.c366367685@nixpkgs.nixlore.dev>
In-Reply-To: <35058@nixpkgs.nixlore.dev>
References: <35058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35058#issuecomment-366367685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35058&attempt_id=d568f26a-bdd5-49a6-bfad-33192c51b729)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d0amnn13hk7694krrwadi8mb7z4px8ck-slic3r-prusa-edition-1.38.7
shrinking /nix/store/d0amnn13hk7694krrwadi8mb7z4px8ck-slic3r-prusa-edition-1.38.7/lib/slic3r-prusa3d/auto/Slic3r/XS/XS.so
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d0amnn13hk7694krrwadi8mb7z4px8ck-slic3r-prusa-edition-1.38.7/lib  /nix/store/d0amnn13hk7694krrwadi8mb7z4px8ck-slic3r-prusa-edition-1.38.7/bin
patching script interpreter paths in /nix/store/d0amnn13hk7694krrwadi8mb7z4px8ck-slic3r-prusa-edition-1.38.7
/nix/store/d0amnn13hk7694krrwadi8mb7z4px8ck-slic3r-prusa-edition-1.38.7/bin/.slic3r-prusa3d-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/sxd8aswa0x5l34v34wjl8zrk6d5sagcx-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/d0amnn13hk7694krrwadi8mb7z4px8ck-slic3r-prusa-edition-1.38.7...
/nix/store/d0amnn13hk7694krrwadi8mb7z4px8ck-slic3r-prusa-edition-1.38.7
```
