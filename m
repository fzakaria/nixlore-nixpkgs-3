From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune: 1.10.0 -> 1.11.0
Date: Mon, 22 Jul 2019 07:36:26 +0000
Message-ID: <65127.rc305707667@nixpkgs.nixlore.dev>
In-Reply-To: <65127.patch.17abf02acdbf@nixpkgs.nixlore.dev>
References: <65127@nixpkgs.nixlore.dev> <65127.patch.17abf02acdbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65127#discussion_r305707667
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/dune/default.nix b/pkgs/development/tools/ocaml/dune/default.nix
> @@ -2,10 +2,10 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "dune";
> -  version = "1.10.0";
> +  version = "1.11.0";
>    src = fetchurl {
> -    url = "https://github.com/ocaml/dune/releases/download/${version}/dune-${version}.tbz";
> -    sha256 = "15fx9rg16g7ig43rg4sdq0wp0br5h1mjxxgv8b15s317vqlfc5pd";
> +    url = "https://github.com/ocaml/dune/releases/download/${version}/dune-build-info-${version}.tbz";

This change looks wrong.
