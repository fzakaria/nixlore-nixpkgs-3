From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] petsc: 3.8.4 -> 3.10.3
Date: Thu, 07 Feb 2019 10:49:08 +0000
Message-ID: <55358.rc254630693@nixpkgs.nixlore.dev>
In-Reply-To: <55358.patch.54c2f41211a9@nixpkgs.nixlore.dev>
References: <55358@nixpkgs.nixlore.dev> <55358.patch.54c2f41211a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55358#discussion_r254630693
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mumps/default.nix b/pkgs/development/libraries/science/math/mumps/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildInputs = [ gfortran blas lapack metis openmpi scalapack scotch ];
> +
> +  meta = {
> +    description = "A parallel sparse direct solver";
> +    homepage = http://mumps-solver.org/;
> +    license = stdenv.lib.licenses.cecill-c;
> +    platforms = stdenv.lib.platforms.all;
> +    maintainers = with lib.maintainers; [ jamtrott ];

`stdenv.lib`
