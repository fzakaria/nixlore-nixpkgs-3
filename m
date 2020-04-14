From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages: jackline: switch to mirage-crypto and update dependencies
Date: Tue, 14 Apr 2020 10:16:16 +0000
Message-ID: <85142.rc408025276@nixpkgs.nixlore.dev>
In-Reply-To: <85142.rc408018172@nixpkgs.nixlore.dev>
References: <85142@nixpkgs.nixlore.dev> <85142.rc408018172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85142#discussion_r408025276
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -538,6 +538,12 @@ let
>  
>      mirage-clock = callPackage ../development/ocaml-modules/mirage-clock { };
>  
> +    mirage-crypto = callPackage ../development/ocaml-modules/mirage-crypto { };
> +
> +    mirage-crypto-rng = callPackage ../development/ocaml-modules/mirage-crypto/rng.nix { };
> +
> +    mirage-crypto-pk = callPackage ../development/ocaml-modules/mirage-crypto/pk.nix { };

Fixed!
