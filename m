From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] petsc: init at version 3.7
Date: Sun, 25 Sep 2016 17:19:18 +0000
Message-ID: <17975.rc80387106@nixpkgs.nixlore.dev>
In-Reply-To: <17975.patch.76195eb7ff78@nixpkgs.nixlore.dev>
References: <17975@nixpkgs.nixlore.dev> <17975.patch.76195eb7ff78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17975#discussion_r80387106
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16702,6 +16702,11 @@ in
>    suitesparse = suitesparse_4_4;
>  
>    superlu = callPackage ../development/libraries/science/math/superlu {};
> +  
> +  petsc = callPackage ../development/libraries/science/math/petsc {
> +    mpi = pkgs.openmpi;
> +	openblas = openblasCompat;

mixed indentation?
