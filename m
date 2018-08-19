From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add licenses
Date: Sun, 19 Aug 2018 14:35:36 +0000
Message-ID: <45336.c414131891@nixpkgs.nixlore.dev>
In-Reply-To: <45336@nixpkgs.nixlore.dev>
References: <45336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45336#issuecomment-414131891
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45336&attempt_id=64a2299a-c82c-420d-af91-ffc772182aab)

Attempted: Xaw3d

Partial log (click to expand)
```
 /nix/store/llyw6zn8bhwj6zw6lzdlxyd25bk0bwn1-coreutils-8.29/bin/install -c -m 644 xaw3d.pc '/nix/store/mgiklbxv715grrrc62h1xizsxfnirask-Xaw3d-1.6.3/lib/pkgconfig'
make[2]: Leaving directory '/build/libXaw3d-1.6.3'
make[1]: Leaving directory '/build/libXaw3d-1.6.3'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mgiklbxv715grrrc62h1xizsxfnirask-Xaw3d-1.6.3
shrinking /nix/store/mgiklbxv715grrrc62h1xizsxfnirask-Xaw3d-1.6.3/lib/libXaw3d.so.8.0.0
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mgiklbxv715grrrc62h1xizsxfnirask-Xaw3d-1.6.3/lib
patching script interpreter paths in /nix/store/mgiklbxv715grrrc62h1xizsxfnirask-Xaw3d-1.6.3
checking for references to /build in /nix/store/mgiklbxv715grrrc62h1xizsxfnirask-Xaw3d-1.6.3...
```
