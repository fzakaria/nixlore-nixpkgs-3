From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.conduit: 1.0.0 -> 1.4.0 and dependencies
Date: Sun, 29 Dec 2019 17:43:11 +0000
Message-ID: <74821.rc361863637@nixpkgs.nixlore.dev>
In-Reply-To: <74821.rc361844558@nixpkgs.nixlore.dev>
References: <74821@nixpkgs.nixlore.dev> <74821.rc361844558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74821#discussion_r361863637
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ipaddr/default.nix b/pkgs/development/ocaml-modules/ipaddr/default.nix
> @@ -1,20 +1,22 @@
> -{ stdenv, fetchurl, buildDunePackage, sexplib, ppx_sexp_conv }:
> +{ stdenv, fetchurl, buildDunePackage, ocaml

Yikes, sorry to force several rounds of this on you. Thanks for staying on top of things.
I just found https://github.com/Synthetica9/nix-linter and used that to find any pesky leftovers.
