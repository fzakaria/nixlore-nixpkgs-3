From: "nalimilan" <nalimilan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [WIP] julia 0.7
Date: Wed, 06 Jun 2018 08:54:24 +0000
Message-ID: <41499.rc193338980@nixpkgs.nixlore.dev>
In-Reply-To: <41499.r126287247@nixpkgs.nixlore.dev>
References: <41499@nixpkgs.nixlore.dev> <41499.r126287247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41499#discussion_r193338980
X-GitHub-Login: nalimilan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/0.7.nix b/pkgs/development/compilers/julia/0.7.nix
> @@ -0,0 +1,200 @@
> [...]
> +, gfortran, m4, makeWrapper, patchelf, perl, which, python2
> +, runCommand
> +, paxctl
> +# libjulia dependencies
> +, libunwind, readline, utf8proc, zlib
> +, llvm, libffi, ncurses
> +# standard library dependencies
> +, curl, fftwSinglePrec, fftw, gmp, libgit2, mpfr, openlibm, openspecfun, pcre2

openspecfun isn't needed anymore for Julia 0.7.
