From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackage.ppx_import: init at 1.1
Date: Fri, 04 Nov 2016 18:03:20 +0000
Message-ID: <20164.rc86601645@nixpkgs.nixlore.dev>
In-Reply-To: <20164.rc86600489@nixpkgs.nixlore.dev>
References: <20164@nixpkgs.nixlore.dev> <20164.rc86600489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20164#discussion_r86601645
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_import/default.nix b/pkgs/development/ocaml-modules/ppx_import/default.nix
> @@ -0,0 +1,31 @@
> +
> +{stdenv, buildOcaml, fetchurl,
> + cppo, ppx_tools, result, ounit, ppx_deriving}:
> +
> +buildOcaml rec {
> +  name = "ppx_import";
> +  version = "v1.1";

Will do.
