From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.angstrom: 0.12.1 -> 0.13.0
Date: Sat, 25 Apr 2020 12:39:26 +0000
Message-ID: <85208.rc415054789@nixpkgs.nixlore.dev>
In-Reply-To: <85208.rc415009704@nixpkgs.nixlore.dev>
References: <85208@nixpkgs.nixlore.dev> <85208.rc415009704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85208#discussion_r415054789
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/angstrom/default.nix b/pkgs/development/ocaml-modules/angstrom/default.nix
> @@ -2,15 +2,15 @@
>  
>  buildDunePackage rec {
>    pname = "angstrom";
> -  version = "0.12.1";
> +  version = "0.13.0";
>  
>    minimumOCamlVersion = "4.03";

Fixed thank you!
