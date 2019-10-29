From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.ocamlearlybird: init at 0.1.5; ocamlPackages.angstrom: 0.10.0 -> 0.12.1
Date: Tue, 29 Oct 2019 11:55:06 +0000
Message-ID: <72171.rc340031285@nixpkgs.nixlore.dev>
In-Reply-To: <72171.rc339919266@nixpkgs.nixlore.dev>
References: <72171@nixpkgs.nixlore.dev> <72171.rc339919266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72171#discussion_r340031285
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -231,6 +231,8 @@ let
>  
>      earley = callPackage ../development/ocaml-modules/earley { };
>  
> +    earlybird = callPackage ../development/ocaml-modules/ocamlearlybird { };

I need a hint here, because the source repository is named `ocamlearlybird`, and the opam package is named `earlybird`. What do you suggest to keep it consistent on nixpkgs?
