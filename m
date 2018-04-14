From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Isso: init at 0.10.6 (plus dependencies)
Date: Sat, 14 Apr 2018 18:04:45 +0000
Message-ID: <34296.rc181559242@nixpkgs.nixlore.dev>
In-Reply-To: <34296.patch.b532cc3766ac@nixpkgs.nixlore.dev>
References: <34296@nixpkgs.nixlore.dev> <34296.patch.b532cc3766ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34296#discussion_r181559242
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1247,7 +1247,7 @@ in {
>  
>    blaze = callPackage ../development/python-modules/blaze { };
>  
> -  # Needed for bleach 1.5.0
> +  # Needed for bleach 1.5.0 and isso 0.10.6

Could you override the html5lib version in the isso expression instead?
