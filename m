From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lammps: update, hoomd-blue, dl_poly: init
Date: Tue, 18 Sep 2018 16:57:22 +0000
Message-ID: <46667.rc218513097@nixpkgs.nixlore.dev>
In-Reply-To: <46667.patch.ae66a9244b28@nixpkgs.nixlore.dev>
References: <46667@nixpkgs.nixlore.dev> <46667.patch.ae66a9244b28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46667#discussion_r218513097
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -322,6 +322,12 @@ in {
>  
>    habanero = callPackage ../development/python-modules/habanero { };
>  
> +  hoomd-blue = callPackage ../applications/science/molecular-dynamics/hoomd-blue { };
> +
> +  hoomd-blue-mpi = callPackage ../applications/science/molecular-dynamics/hoomd-blue {

Do we need this attribute when one can also just override?
