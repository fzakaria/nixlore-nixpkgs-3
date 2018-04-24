From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glpk: Add gmp support
Date: Tue, 24 Apr 2018 07:07:35 +0000
Message-ID: <39381.c383826564@nixpkgs.nixlore.dev>
In-Reply-To: <39381@nixpkgs.nixlore.dev>
References: <39381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39381#issuecomment-383826564
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39381&attempt_id=9468b222-9c9d-433b-b934-4439f6224b1e)

Attempted: glpk

Partial log (click to expand)
```
/nix/store/gsh5qb0c6rlg32gcpvqd0w6clnj0x5ni-glpk-4.65
make[1]: Leaving directory '/build/glpk-4.65'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gsh5qb0c6rlg32gcpvqd0w6clnj0x5ni-glpk-4.65
shrinking /nix/store/gsh5qb0c6rlg32gcpvqd0w6clnj0x5ni-glpk-4.65/lib/libglpk.so.40.3.0
shrinking /nix/store/gsh5qb0c6rlg32gcpvqd0w6clnj0x5ni-glpk-4.65/bin/glpsol
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gsh5qb0c6rlg32gcpvqd0w6clnj0x5ni-glpk-4.65/lib  /nix/store/gsh5qb0c6rlg32gcpvqd0w6clnj0x5ni-glpk-4.65/bin
patching script interpreter paths in /nix/store/gsh5qb0c6rlg32gcpvqd0w6clnj0x5ni-glpk-4.65
checking for references to /build in /nix/store/gsh5qb0c6rlg32gcpvqd0w6clnj0x5ni-glpk-4.65...
```
