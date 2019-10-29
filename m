From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.ocamlearlybird: init at 0.1.5; ocamlPackages.angstrom: 0.10.0 -> 0.12.1
Date: Tue, 29 Oct 2019 07:16:17 +0000
Message-ID: <72171.rc339919266@nixpkgs.nixlore.dev>
In-Reply-To: <72171.patch.432258f0da7e@nixpkgs.nixlore.dev>
References: <72171@nixpkgs.nixlore.dev> <72171.patch.432258f0da7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72171#discussion_r339919266
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -231,6 +231,8 @@ let
>  
>      earley = callPackage ../development/ocaml-modules/earley { };
>  
> +    earlybird = callPackage ../development/ocaml-modules/ocamlearlybird { };

What’s the name of this package? “earlybird” or “ocamlearlybird”? There is contradictory information on this line.
