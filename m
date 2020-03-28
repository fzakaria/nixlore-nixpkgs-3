From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OCaml: default to version 4.09
Date: Sat, 28 Mar 2020 13:38:04 +0000
Message-ID: <83592.rc399663546@nixpkgs.nixlore.dev>
In-Reply-To: <83592.patch.7846916479c6@nixpkgs.nixlore.dev>
References: <83592@nixpkgs.nixlore.dev> <83592.patch.7846916479c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83592#discussion_r399663546
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -1232,5 +1232,5 @@ in let inherit (pkgs) callPackage; in rec
>  
>    ocamlPackages_latest = ocamlPackages_4_10;
>  
> -  ocamlPackages = ocamlPackages_4_08;
> +  ocamlPackages = ocamlPackages_4_09;

What are our policies for keeping version of the ocaml compiler though?
Which of these version are still maintained upstream?
