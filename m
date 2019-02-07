From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] petsc: 3.8.4 -> 3.10.3
Date: Thu, 07 Feb 2019 10:49:38 +0000
Message-ID: <55358.rc254630850@nixpkgs.nixlore.dev>
In-Reply-To: <55358.patch.c2f003bbadc3@nixpkgs.nixlore.dev>
References: <55358@nixpkgs.nixlore.dev> <55358.patch.c2f003bbadc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55358#discussion_r254630850
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
> @@ -1,50 +1,90 @@
> [...]
> +  checkTarget = "test";
>  
>    meta = {
>      description = "Library of linear algebra algorithms for solving partial differential equations";
>      homepage = https://www.mcs.anl.gov/petsc/index.html;
>      platforms = stdenv.lib.platforms.all;
>      license = stdenv.lib.licenses.bsd2;
> +    maintainers = with lib.maintainers; [ jamtrott ];

`stdenv.lib`
