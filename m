From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: 4.12.1 -> 4.13
Date: Wed, 03 Oct 2018 22:36:44 +0000
Message-ID: <47826.c426826561@nixpkgs.nixlore.dev>
In-Reply-To: <47826@nixpkgs.nixlore.dev>
References: <47826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47826#issuecomment-426826561
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47826&attempt_id=a3641898-cae4-455c-aa2f-ba09b9fc919a)

Attempted: cgal

Partial log (click to expand)
```
shrinking /nix/store/p194xmd99lmj4a225ndxdc54wkd0w3kw-cgal-4.13/lib/libCGAL_ImageIO.so.13.0.2
shrinking /nix/store/p194xmd99lmj4a225ndxdc54wkd0w3kw-cgal-4.13/lib/libCGAL.so.13.0.2
gzipping man pages under /nix/store/p194xmd99lmj4a225ndxdc54wkd0w3kw-cgal-4.13/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p194xmd99lmj4a225ndxdc54wkd0w3kw-cgal-4.13/lib  /nix/store/p194xmd99lmj4a225ndxdc54wkd0w3kw-cgal-4.13/bin
patching script interpreter paths in /nix/store/p194xmd99lmj4a225ndxdc54wkd0w3kw-cgal-4.13
/nix/store/p194xmd99lmj4a225ndxdc54wkd0w3kw-cgal-4.13/bin/cgal_create_CMakeLists: interpreter directive changed from "/bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/p194xmd99lmj4a225ndxdc54wkd0w3kw-cgal-4.13/bin/cgal_create_cmake_script: interpreter directive changed from "/bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/p194xmd99lmj4a225ndxdc54wkd0w3kw-cgal-4.13/bin/cgal_make_macosx_app: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/p194xmd99lmj4a225ndxdc54wkd0w3kw-cgal-4.13...
```
