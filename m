From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] MCFM: init at 8.2
Date: Fri, 19 Oct 2018 02:54:03 +0000
Message-ID: <48674.rc226522459@nixpkgs.nixlore.dev>
In-Reply-To: <48674.rc226467200@nixpkgs.nixlore.dev>
References: <48674@nixpkgs.nixlore.dev> <48674.rc226467200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48674#discussion_r226522459
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21195,6 +21195,8 @@ with pkgs;
>  
>    ### PHYSICS
>  
> +  mcfm = callPackage ../applications/science/physics/MCFM { stdenv = gccStdenv; };

This is explained on the official site

> Version 8.1 of the code requires and only supports the GNU compiler collection with at least version 4.9 including the C++11 compiler g++ and the Fortran compiler gfortran.
