From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.conduit: 1.0.0 -> 1.4.0 and dependencies
Date: Sat, 28 Dec 2019 07:36:18 +0000
Message-ID: <74821.rc361781954@nixpkgs.nixlore.dev>
In-Reply-To: <74821.patch.fa169a8f0522@nixpkgs.nixlore.dev>
References: <74821@nixpkgs.nixlore.dev> <74821.patch.fa169a8f0522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74821#discussion_r361781954
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ipaddr/default.nix b/pkgs/development/ocaml-modules/ipaddr/default.nix
> @@ -1,20 +1,24 @@
> [...]
> +}:
>  
>  buildDunePackage rec {
>    pname = "ipaddr";
> -  version = "2.8.0";
> +  version = "3.1.0";
>  
>    src = fetchurl {

The `version` and `src` attributes should be inherited from `macaddr`.
