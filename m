From: "borisbabic" <borisbabic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitAndTools.pre-commit: init at 1.10.4
Date: Mon, 30 Jul 2018 21:38:45 +0000
Message-ID: <44239.rc206330875@nixpkgs.nixlore.dev>
In-Reply-To: <44239.rc206310864@nixpkgs.nixlore.dev>
References: <44239@nixpkgs.nixlore.dev> <44239.rc206310864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44239#discussion_r206330875
X-GitHub-Login: borisbabic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -186,6 +186,8 @@ in {
>  
>    asn1crypto = callPackage ../development/python-modules/asn1crypto { };
>  
> +  aspy.yaml = callPackage ../development/python-modules/aspy.yaml { };

Yeah, I wasn't sure what to do with the period, I changed it now to `-`.
