From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glpk: Add gmp support
Date: Tue, 24 Apr 2018 07:09:47 +0000
Message-ID: <39381.c383827051@nixpkgs.nixlore.dev>
In-Reply-To: <39381@nixpkgs.nixlore.dev>
References: <39381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39381#issuecomment-383827051
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39381&attempt_id=972cb9bb-6c8b-4532-bfcc-5cfc8c5e80db)

Attempted: glpk

Partial log (click to expand)
```
make[1]: Leaving directory '/build/glpk-4.65'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1r5p3l7zzck54sniry61c236n25n3idg-glpk-4.65
shrinking /nix/store/1r5p3l7zzck54sniry61c236n25n3idg-glpk-4.65/bin/glpsol
shrinking /nix/store/1r5p3l7zzck54sniry61c236n25n3idg-glpk-4.65/lib/libglpk.so.40.3.0
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1r5p3l7zzck54sniry61c236n25n3idg-glpk-4.65/lib  /nix/store/1r5p3l7zzck54sniry61c236n25n3idg-glpk-4.65/bin
patching script interpreter paths in /nix/store/1r5p3l7zzck54sniry61c236n25n3idg-glpk-4.65
checking for references to /build in /nix/store/1r5p3l7zzck54sniry61c236n25n3idg-glpk-4.65...
/nix/store/1r5p3l7zzck54sniry61c236n25n3idg-glpk-4.65
```
