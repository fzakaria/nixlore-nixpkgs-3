From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.angstrom: 0.12.1 -> 0.13.0
Date: Sat, 25 Apr 2020 08:01:59 +0000
Message-ID: <85208.rc415009704@nixpkgs.nixlore.dev>
In-Reply-To: <85208.patch.1bdce50843f6@nixpkgs.nixlore.dev>
References: <85208@nixpkgs.nixlore.dev> <85208.patch.1bdce50843f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85208#discussion_r415009704
X-GitHub-Login: vbgl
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

This should be raised to 4.04.
