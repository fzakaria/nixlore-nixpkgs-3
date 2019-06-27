From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mathematica: 11.3.0 -> 12.0.0
Date: Thu, 27 Jun 2019 16:02:45 +0000
Message-ID: <63843.rc298253753@nixpkgs.nixlore.dev>
In-Reply-To: <63843.patch.fcd78072ef27@nixpkgs.nixlore.dev>
References: <63843@nixpkgs.nixlore.dev> <63843.patch.fcd78072ef27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63843#discussion_r298253753
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22554,9 +22554,9 @@ in
>  
>    magma = callPackage ../development/libraries/science/math/magma { };
>  
> -  mathematica = callPackage ../applications/science/math/mathematica { };
>    mathematica9 = callPackage ../applications/science/math/mathematica/9.nix { };
>    mathematica10 = callPackage ../applications/science/math/mathematica/10.nix { };
> +  mathematica11 = callPackage ../applications/science/math/mathematica/11.nix { };

Do you mind adding yourself to `mathematica11.meta.maintainers`?
