From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] petsc: 3.8.4 -> 3.10.3
Date: Thu, 07 Feb 2019 10:48:49 +0000
Message-ID: <55358.rc254630570@nixpkgs.nixlore.dev>
In-Reply-To: <55358.patch.a6a9e03907ed@nixpkgs.nixlore.dev>
References: <55358@nixpkgs.nixlore.dev> <55358.patch.a6a9e03907ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55358#discussion_r254630570
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/hypre/default.nix b/pkgs/development/libraries/science/math/hypre/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildInputs = [ cmake gfortran openmpi ];
> +
> +  meta = {
> +    description = "Scalable linear solvers and multigrid methods";
> +    homepage = https://computation.llnl.gov/projects/hypre-scalable-linear-solvers-multigrid-methods;
> +    license = stdenv.lib.licenses.lgpl21;
> +    platforms = stdenv.lib.platforms.all;
> +    maintainers = with lib.maintainers; [ jamtrott ];

`stdenv.lib`
