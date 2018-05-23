From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: gfortran -> nativeBuildInputs (fix #40976)
Date: Wed, 23 May 2018 11:52:39 +0000
Message-ID: <40984.c391319264@nixpkgs.nixlore.dev>
In-Reply-To: <40984@nixpkgs.nixlore.dev>
References: <40984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40984#issuecomment-391319264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40984&attempt_id=32497e36-64ac-4a30-a8b0-9f56811dc23e)

Attempted: gmsh

Partial log (click to expand)
```
-- Installing: /nix/store/pyj8mxbpn9xrqdw7nz39bgi3l6jfiqnv-gmsh-3.0.6/share/man/man1/gmsh.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pyj8mxbpn9xrqdw7nz39bgi3l6jfiqnv-gmsh-3.0.6
shrinking /nix/store/pyj8mxbpn9xrqdw7nz39bgi3l6jfiqnv-gmsh-3.0.6/bin/gmsh
gzipping man pages under /nix/store/pyj8mxbpn9xrqdw7nz39bgi3l6jfiqnv-gmsh-3.0.6/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pyj8mxbpn9xrqdw7nz39bgi3l6jfiqnv-gmsh-3.0.6/bin
patching script interpreter paths in /nix/store/pyj8mxbpn9xrqdw7nz39bgi3l6jfiqnv-gmsh-3.0.6
checking for references to /build in /nix/store/pyj8mxbpn9xrqdw7nz39bgi3l6jfiqnv-gmsh-3.0.6...
/nix/store/pyj8mxbpn9xrqdw7nz39bgi3l6jfiqnv-gmsh-3.0.6
```
