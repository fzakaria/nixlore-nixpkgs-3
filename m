From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.conduit: 1.0.0 -> 1.4.0 and dependencies
Date: Sun, 29 Dec 2019 00:59:26 +0000
Message-ID: <74821.rc361820952@nixpkgs.nixlore.dev>
In-Reply-To: <74821.rc361782347@nixpkgs.nixlore.dev>
References: <74821@nixpkgs.nixlore.dev> <74821.rc361782347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74821#discussion_r361820952
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/conduit/default.nix b/pkgs/development/ocaml-modules/conduit/default.nix
> @@ -1,26 +1,26 @@
> -{ stdenv, fetchFromGitHub, buildDunePackage
> -, ppx_sexp_conv
> -, astring, ipaddr, uri
> +{ stdenv, fetchFromGitHub, buildDunePackage, ocaml

Oops.
