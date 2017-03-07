From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] init a collection of bioinformatics tools
Date: Tue, 07 Mar 2017 22:09:35 +0000
Message-ID: <23585.rc104792866@nixpkgs.nixlore.dev>
In-Reply-To: <23585.patch.ace4b19fec01@nixpkgs.nixlore.dev>
References: <23585@nixpkgs.nixlore.dev> <23585.patch.ace4b19fec01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23585#discussion_r104792866
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17004,12 +17006,20 @@ with pkgs;
> [...]
> +
>    plink = callPackage ../applications/science/biology/plink/default.nix { };
>  
>    plink-ng = callPackage ../applications/science/biology/plink-ng/default.nix { };
>  
>    samtools = callPackage ../applications/science/biology/samtools/default.nix { };
>  
> +  SnpEff = callPackage ../applications/science/biology/SnpEff/default.nix { };

I would suggest using lowercase letters here. Not a hard requirement but when possible it is preferred.
