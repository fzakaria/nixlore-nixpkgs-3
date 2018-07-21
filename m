From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: 1.1.5 -> 1.1.6
Date: Sat, 21 Jul 2018 17:23:21 +0000
Message-ID: <43902.c406811100@nixpkgs.nixlore.dev>
In-Reply-To: <43902@nixpkgs.nixlore.dev>
References: <43902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43902#issuecomment-406811100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43902&attempt_id=15d40c90-3629-4231-9037-07b0d42afe7a)

Attempted: tiled

Partial log (click to expand)
```
shrinking /nix/store/w5j1jjzjcynml5g1dmgz13iraqb2rwi2-tiled-1.1.6/lib/tiled/plugins/libcsv.so
shrinking /nix/store/w5j1jjzjcynml5g1dmgz13iraqb2rwi2-tiled-1.1.6/lib/libtiled.so.1.0.0
gzipping man pages under /nix/store/w5j1jjzjcynml5g1dmgz13iraqb2rwi2-tiled-1.1.6/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w5j1jjzjcynml5g1dmgz13iraqb2rwi2-tiled-1.1.6/lib  /nix/store/w5j1jjzjcynml5g1dmgz13iraqb2rwi2-tiled-1.1.6/bin
patching script interpreter paths in /nix/store/w5j1jjzjcynml5g1dmgz13iraqb2rwi2-tiled-1.1.6
checking for references to /build in /nix/store/w5j1jjzjcynml5g1dmgz13iraqb2rwi2-tiled-1.1.6...
postPatchMkspecs
postPatchMkspecs
/nix/store/w5j1jjzjcynml5g1dmgz13iraqb2rwi2-tiled-1.1.6
```
