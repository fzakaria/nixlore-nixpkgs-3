From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: fix + add multinomials 1.3 + coqeal 1.0.0
Date: Thu, 27 Jun 2019 08:17:16 +0000
Message-ID: <62718.rc298057869@nixpkgs.nixlore.dev>
In-Reply-To: <62718.patch.7d099c1d9262@nixpkgs.nixlore.dev>
References: <62718@nixpkgs.nixlore.dev> <62718.patch.7d099c1d9262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62718#discussion_r298057869
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -54,20 +54,20 @@ let
> [...]
>          mathcomp-finmap mathcomp-bigenough mathcomp-analysis
> -        mathcomp-multinomials mathcomp-real-closed
> +        mathcomp-multinomials mathcomp-real-closed mathcomp-coqeal
>  
>          mathcomp_1_7-finmap mathcomp_1_7-bigenough mathcomp_1_7-analysis
>          mathcomp_1_7-multinomials mathcomp_1_7-real-closed
> -        mathcomp_1_7-finmap_1_0
> +        mathcomp_1_7-finmap_1_0 mathcomp_1_7-coqeal

This guy does not exist (mathcomp_1_7-coqeal)
