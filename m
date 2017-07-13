From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bump slurm, add pyslurm
Date: Thu, 13 Jul 2017 18:08:36 +0000
Message-ID: <27350.rc127289991@nixpkgs.nixlore.dev>
In-Reply-To: <27350.patch.b917a8760ef6@nixpkgs.nixlore.dev>
References: <27350@nixpkgs.nixlore.dev> <27350.patch.b917a8760ef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27350#discussion_r127289991
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11485,9 +11485,9 @@ with pkgs;
>  
>    storm = callPackage ../servers/computing/storm { };
>  
> -  slurm-llnl = callPackage ../servers/computing/slurm { gtk2 = null; };
> +  slurm = callPackage ../servers/computing/slurm { gtk2 = null; };
>  
> -  slurm-llnl-full = appendToName "full" (callPackage ../servers/computing/slurm { });

It is cool to leave an alias.
