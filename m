From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblapack: 3.4.1 -> 3.8.0
Date: Sun, 06 May 2018 19:56:02 +0000
Message-ID: <40041.c386908638@nixpkgs.nixlore.dev>
In-Reply-To: <40041@nixpkgs.nixlore.dev>
References: <40041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40041#issuecomment-386908638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40041&attempt_id=630d0725-0690-4c13-a75e-568c585a3eb9)

Attempted: liblapack

Partial log (click to expand)
```
-- Installing: /nix/store/m8bgjcy0fhc1l02kpz2s7ayj6gd5p017-liblapack-3.8.0/lib/cmake/lapack-3.8.0/lapack-config.cmake
-- Installing: /nix/store/m8bgjcy0fhc1l02kpz2s7ayj6gd5p017-liblapack-3.8.0/lib/cmake/lapack-3.8.0/lapack-config-version.cmake
-- Installing: /nix/store/m8bgjcy0fhc1l02kpz2s7ayj6gd5p017-liblapack-3.8.0/lib/liblapack.a
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m8bgjcy0fhc1l02kpz2s7ayj6gd5p017-liblapack-3.8.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m8bgjcy0fhc1l02kpz2s7ayj6gd5p017-liblapack-3.8.0/lib
patching script interpreter paths in /nix/store/m8bgjcy0fhc1l02kpz2s7ayj6gd5p017-liblapack-3.8.0
checking for references to /build in /nix/store/m8bgjcy0fhc1l02kpz2s7ayj6gd5p017-liblapack-3.8.0...
/nix/store/m8bgjcy0fhc1l02kpz2s7ayj6gd5p017-liblapack-3.8.0
```
