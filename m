From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyopengl: fix build
Date: Sun, 06 May 2018 14:11:39 +0000
Message-ID: <40029.c386882232@nixpkgs.nixlore.dev>
In-Reply-To: <40029@nixpkgs.nixlore.dev>
References: <40029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40029#issuecomment-386882232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40029&attempt_id=e4fdb578-18c9-4f0d-b78e-fdca706c02f7)

Attempted: pythonPackages.pyopengl

Partial log (click to expand)
```
installing
/private/tmp/nix-build-python2.7-pyopengl-3.1.0.drv-0/PyOpenGL-3.1.0/dist /private/tmp/nix-build-python2.7-pyopengl-3.1.0.drv-0/PyOpenGL-3.1.0
Processing ./PyOpenGL-3.1.0-py2-none-any.whl
Installing collected packages: PyOpenGL
Successfully installed PyOpenGL-3.1.0
/private/tmp/nix-build-python2.7-pyopengl-3.1.0.drv-0/PyOpenGL-3.1.0
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fgwkbs611kikphiin7adsrdy6w528sfb-python2.7-pyopengl-3.1.0/lib
patching script interpreter paths in /nix/store/fgwkbs611kikphiin7adsrdy6w528sfb-python2.7-pyopengl-3.1.0
```
