From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] BLAS/LAPACK fix fallout from #83888
Date: Tue, 21 Apr 2020 00:03:16 +0000
Message-ID: <85636.rc411773602@nixpkgs.nixlore.dev>
In-Reply-To: <85636.patch.a6a502fca05a@nixpkgs.nixlore.dev>
References: <85636@nixpkgs.nixlore.dev> <85636.patch.a6a502fca05a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85636#discussion_r411773602
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/default.nix b/pkgs/development/libraries/science/math/magma/default.nix
> @@ -1,8 +1,4 @@
> -{ stdenv, fetchurl, cmake, gfortran, cudatoolkit, libpthreadstubs, lapack, blas
> -, mklSupport ? false, mkl ? null
> -}:

Looks better now!
