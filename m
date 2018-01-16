From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell Cabal Flags Being Ignored?
Date: Tue, 16 Jan 2018 14:45:04 +0000
Message-ID: <33926.c357982035@nixpkgs.nixlore.dev>
In-Reply-To: <33926@nixpkgs.nixlore.dev>
References: <33926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33926#issuecomment-357982035
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it compiles but linking fails:

```
[27 of 27] Compiling Numeric.LinearAlgebra.HMatrix ( src/Numeric/LinearAlgebra/HMatrix.hs, dist/build/Numeric/LinearAlgebra/HMatrix.o )
ld: framework not found Accelerate
clang-4.0: error: linker command failed with exit code 1 (use -v to see invocation)
`cc' failed in phase `Linker'. (Exit code: 1)
note: keeping build directory ‘/private/tmp/nix-build-hmatrix-0.18.1.1.drv-41’
builder for ‘/nix/store/nxjafarxcbkhkbzc272fhihqlh7m3cs2-hmatrix-0.18.1.1.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/jb22nf039plngnc8w107nay0zzpl5hdx-project1-1.0.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/jb22nf039plngnc8w107nay0zzpl5hdx-project1-1.0.0.drv’ failed
```
