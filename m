From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitAndTools.pre-commit: init at 1.10.4
Date: Mon, 30 Jul 2018 20:33:54 +0000
Message-ID: <44239.rc206311812@nixpkgs.nixlore.dev>
In-Reply-To: <44239.rc206310864@nixpkgs.nixlore.dev>
References: <44239@nixpkgs.nixlore.dev> <44239.rc206310864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44239#discussion_r206311812
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -186,6 +186,8 @@ in {
>  
>    asn1crypto = callPackage ../development/python-modules/asn1crypto { };
>  
> +  aspy.yaml = callPackage ../development/python-modules/aspy.yaml { };

preferable even a `-`, so to follow the PEP on normalized names.
