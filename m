From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add licenses
Date: Sun, 19 Aug 2018 14:36:49 +0000
Message-ID: <45336.c414131961@nixpkgs.nixlore.dev>
In-Reply-To: <45336@nixpkgs.nixlore.dev>
References: <45336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45336#issuecomment-414131961
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45336&attempt_id=39f41749-8194-4794-a277-51577f6dc4fe)

Attempted: Xaw3d

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libXaw3d-1.6.3'
make[1]: Leaving directory '/build/libXaw3d-1.6.3'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gzq27cb8qy50qgxqvn1pssq10a7rc7ig-Xaw3d-1.6.3
shrinking /nix/store/gzq27cb8qy50qgxqvn1pssq10a7rc7ig-Xaw3d-1.6.3/lib/libXaw3d.so.8.0.0
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gzq27cb8qy50qgxqvn1pssq10a7rc7ig-Xaw3d-1.6.3/lib
patching script interpreter paths in /nix/store/gzq27cb8qy50qgxqvn1pssq10a7rc7ig-Xaw3d-1.6.3
checking for references to /build in /nix/store/gzq27cb8qy50qgxqvn1pssq10a7rc7ig-Xaw3d-1.6.3...
/nix/store/gzq27cb8qy50qgxqvn1pssq10a7rc7ig-Xaw3d-1.6.3
```
