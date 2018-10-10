From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Remove camlp5 transitional
Date: Wed, 10 Oct 2018 17:39:52 +0000
Message-ID: <48159.rc224174876@nixpkgs.nixlore.dev>
In-Reply-To: <48159.rc224150322@nixpkgs.nixlore.dev>
References: <48159@nixpkgs.nixlore.dev> <48159.rc224150322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48159#discussion_r224174876
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -674,6 +665,8 @@ let
>  
>      process = callPackage ../development/ocaml-modules/process { };
>  
> +    prooftree = callPackage  ../applications/science/logic/prooftree { };

I see.
