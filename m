From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppxfind: dontStrip for all versions
Date: Thu, 09 Jan 2020 03:29:51 +0000
Message-ID: <77353.rc364545622@nixpkgs.nixlore.dev>
In-Reply-To: <77353.rc364545117@nixpkgs.nixlore.dev>
References: <77353@nixpkgs.nixlore.dev> <77353.rc364545117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77353#discussion_r364545622
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppxfind/default.nix b/pkgs/development/ocaml-modules/ppxfind/default.nix
> @@ -12,14 +12,12 @@ buildDunePackage (rec {
> [...]
> +
>  	meta = {
>  		homepage = "https://github.com/diml/ppxfind";
>  		description = "ocamlfind ppx tool";
>  		license = lib.licenses.bsd3;
>  		maintainers = [ lib.maintainers.vbgl ];
>  	};
> -} // (

I suppose not in light of your other suggestion
