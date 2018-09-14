From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lammps: update, hoomd-blue, dl_poly: init
Date: Fri, 14 Sep 2018 22:14:45 +0000
Message-ID: <46667.rc217855095@nixpkgs.nixlore.dev>
In-Reply-To: <46667.patch.397e15f89e84@nixpkgs.nixlore.dev>
References: <46667@nixpkgs.nixlore.dev> <46667.patch.397e15f89e84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46667#discussion_r217855095
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20894,14 +20894,19 @@ with pkgs;
>  
>    ### SCIENCE/MOLECULAR-DYNAMICS
>  
> +  dl-poly-classic-mpi = callPackage ../applications/science/molecular-dynamics/dl-poly-classic {
> +    mpi = openmpi;
> +  };
> +
> +  # hoomd-blue in python-packages.nix

That line can be deleted?
