From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp: 1.6.4 -> 1.7.0
Date: Tue, 24 Apr 2018 19:01:54 +0000
Message-ID: <39415.c384044055@nixpkgs.nixlore.dev>
In-Reply-To: <39415@nixpkgs.nixlore.dev>
References: <39415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39415#issuecomment-384044055
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39415&attempt_id=36673a58-eed1-4e48-bdbb-779a25b7a430)

Attempted: coqPackages.mathcomp

Partial log (click to expand)
```
INSTALL ssreflect/ssrmatching.glob /nix/store/8xbl0nsmck8qsxwdaz19zkz41b3d9add-coq8.7-mathcomp-1.7.0/lib/coq/8.7/user-contrib/mathcomp/ssreflect/
INSTALL ssreflect/tuple.glob /nix/store/8xbl0nsmck8qsxwdaz19zkz41b3d9add-coq8.7-mathcomp-1.7.0/lib/coq/8.7/user-contrib/mathcomp/ssreflect/
make[1]: Entering directory '/build/math-comp-mathcomp-1.7.0/mathcomp'
make[1]: Leaving directory '/build/math-comp-mathcomp-1.7.0/mathcomp'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8xbl0nsmck8qsxwdaz19zkz41b3d9add-coq8.7-mathcomp-1.7.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8xbl0nsmck8qsxwdaz19zkz41b3d9add-coq8.7-mathcomp-1.7.0/lib
patching script interpreter paths in /nix/store/8xbl0nsmck8qsxwdaz19zkz41b3d9add-coq8.7-mathcomp-1.7.0
checking for references to /build in /nix/store/8xbl0nsmck8qsxwdaz19zkz41b3d9add-coq8.7-mathcomp-1.7.0...
```
