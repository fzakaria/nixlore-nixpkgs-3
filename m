From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyopengl: fix build
Date: Sun, 06 May 2018 14:09:37 +0000
Message-ID: <40029.c386882076@nixpkgs.nixlore.dev>
In-Reply-To: <40029@nixpkgs.nixlore.dev>
References: <40029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40029#issuecomment-386882076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40029&attempt_id=f36eb95e-ba15-45d6-b407-f81966c45c5f)

Attempted: pythonPackages.pyopengl

Partial log (click to expand)
```
Processing ./PyOpenGL-3.1.0-py2-none-any.whl
Installing collected packages: PyOpenGL
Successfully installed PyOpenGL-3.1.0
/build/PyOpenGL-3.1.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4bv5akrzx7vsrb4nr8hrd6q261sq8xpm-python2.7-pyopengl-3.1.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4bv5akrzx7vsrb4nr8hrd6q261sq8xpm-python2.7-pyopengl-3.1.0/lib
patching script interpreter paths in /nix/store/4bv5akrzx7vsrb4nr8hrd6q261sq8xpm-python2.7-pyopengl-3.1.0
checking for references to /build in /nix/store/4bv5akrzx7vsrb4nr8hrd6q261sq8xpm-python2.7-pyopengl-3.1.0...
```
