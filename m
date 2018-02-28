From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] petsc: 3.7.6 -> 3.8.3
Date: Wed, 28 Feb 2018 11:07:55 +0000
Message-ID: <35958.c369206276@nixpkgs.nixlore.dev>
In-Reply-To: <35958@nixpkgs.nixlore.dev>
References: <35958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35958#issuecomment-369206276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35958&attempt_id=aaee40b0-2754-4614-aca1-d915eb2b550b)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/79yn486wpiljbnkyl4kwkn5x8xj90ll8-blas-3.7.1
shrinking /nix/store/79yn486wpiljbnkyl4kwkn5x8xj90ll8-blas-3.7.1/lib/libblas.so.3.7.1
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/79yn486wpiljbnkyl4kwkn5x8xj90ll8-blas-3.7.1/lib
patching script interpreter paths in /nix/store/79yn486wpiljbnkyl4kwkn5x8xj90ll8-blas-3.7.1
checking for references to /build in /nix/store/79yn486wpiljbnkyl4kwkn5x8xj90ll8-blas-3.7.1...
cannot build derivation '/nix/store/jglsfw1hn9y10nn3s1makxz03b43rd3x-petsc-3.8.3.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/jglsfw1hn9y10nn3s1makxz03b43rd3x-petsc-3.8.3.drv' failed
```
