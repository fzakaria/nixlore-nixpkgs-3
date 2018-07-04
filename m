From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boomerang: 2018-01-18 -> 2018-07-03
Date: Wed, 04 Jul 2018 02:10:11 +0000
Message-ID: <42965.c402342241@nixpkgs.nixlore.dev>
In-Reply-To: <42965@nixpkgs.nixlore.dev>
References: <42965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42965#issuecomment-402342241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42965&attempt_id=eae5b6fb-6c96-432e-a906-70d76cf4d6ef)

Attempted: boomerang

Partial log (click to expand)
```
shrinking /nix/store/pnyfgp6p5r6cjmkw05bhp62lz5ng66gr-boomerang-0.4.0-alpha-2018-07-03/lib/boomerang/plugins/loader/libboomerang-HpSomLoader.so
shrinking /nix/store/pnyfgp6p5r6cjmkw05bhp62lz5ng66gr-boomerang-0.4.0-alpha-2018-07-03/lib/boomerang/plugins/loader/libboomerang-MachOLoader.so
shrinking /nix/store/pnyfgp6p5r6cjmkw05bhp62lz5ng66gr-boomerang-0.4.0-alpha-2018-07-03/lib/boomerang/plugins/loader/libboomerang-DOS4GWLoader.so
shrinking /nix/store/pnyfgp6p5r6cjmkw05bhp62lz5ng66gr-boomerang-0.4.0-alpha-2018-07-03/lib/boomerang/plugins/loader/libboomerang-ExeLoader.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pnyfgp6p5r6cjmkw05bhp62lz5ng66gr-boomerang-0.4.0-alpha-2018-07-03/lib  /nix/store/pnyfgp6p5r6cjmkw05bhp62lz5ng66gr-boomerang-0.4.0-alpha-2018-07-03/bin
patching script interpreter paths in /nix/store/pnyfgp6p5r6cjmkw05bhp62lz5ng66gr-boomerang-0.4.0-alpha-2018-07-03
checking for references to /build in /nix/store/pnyfgp6p5r6cjmkw05bhp62lz5ng66gr-boomerang-0.4.0-alpha-2018-07-03...
postPatchMkspecs
/nix/store/pnyfgp6p5r6cjmkw05bhp62lz5ng66gr-boomerang-0.4.0-alpha-2018-07-03
```
