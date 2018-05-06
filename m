From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyopengl: fix build
Date: Sun, 06 May 2018 14:09:48 +0000
Message-ID: <40029.c386882097@nixpkgs.nixlore.dev>
In-Reply-To: <40029@nixpkgs.nixlore.dev>
References: <40029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40029#issuecomment-386882097
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40029&attempt_id=51f44463-129f-4dbe-8d08-255cc5e1be67)

Attempted: pythonPackages.pyopengl

Partial log (click to expand)
```
Installing collected packages: PyOpenGL
Successfully installed PyOpenGL-3.1.0
/build/PyOpenGL-3.1.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8i7rvvvh1wgrd1aangvw7p7z5n1q19d4-python2.7-pyopengl-3.1.0
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8i7rvvvh1wgrd1aangvw7p7z5n1q19d4-python2.7-pyopengl-3.1.0/lib
patching script interpreter paths in /nix/store/8i7rvvvh1wgrd1aangvw7p7z5n1q19d4-python2.7-pyopengl-3.1.0
checking for references to /build in /nix/store/8i7rvvvh1wgrd1aangvw7p7z5n1q19d4-python2.7-pyopengl-3.1.0...
/nix/store/8i7rvvvh1wgrd1aangvw7p7z5n1q19d4-python2.7-pyopengl-3.1.0
```
