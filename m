From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.conduit: 1.0.0 -> 1.4.0 and dependencies
Date: Thu, 19 Dec 2019 02:14:38 +0000
Message-ID: <74821.rc359658267@nixpkgs.nixlore.dev>
In-Reply-To: <74821.rc354343303@nixpkgs.nixlore.dev>
References: <74821@nixpkgs.nixlore.dev> <74821.rc354343303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74821#discussion_r359658267
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/conduit/lwt.nix b/pkgs/development/ocaml-modules/conduit/lwt.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, buildDunePackage, ppx_sexp_conv, conduit, ocaml_lwt }:
> +{ stdenv, buildDunePackage, ppx_sexp_conv, sexplib, conduit, ocaml_lwt }:

Huh indeed - must be some leftovers from intermediate state
