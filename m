From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml-cstruct & ocaml-nocrypto update
Date: Sun, 06 Nov 2016 16:27:41 +0000
Message-ID: <20199.rc86690051@nixpkgs.nixlore.dev>
In-Reply-To: <20199.rc86688731@nixpkgs.nixlore.dev>
References: <20199@nixpkgs.nixlore.dev> <20199.rc86688731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20199#discussion_r86690051
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/nocrypto/default.nix b/pkgs/development/ocaml-modules/nocrypto/default.nix
> @@ -1,28 +1,37 @@
> -{ stdenv, fetchzip, ocaml, findlib, cstruct, type_conv, zarith, ounit }:
> +{ stdenv, buildOcaml, fetchFromGitHub, ocaml, findlib, cstruct, type_conv, zarith, ounit, ocaml_oasis, ppx_sexp_conv

Thank you, will remove!
