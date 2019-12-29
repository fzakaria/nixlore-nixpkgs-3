From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.conduit: 1.0.0 -> 1.4.0 and dependencies
Date: Sun, 29 Dec 2019 11:55:47 +0000
Message-ID: <74821.rc361845015@nixpkgs.nixlore.dev>
In-Reply-To: <74821.patch.fa169a8f0522@nixpkgs.nixlore.dev>
References: <74821@nixpkgs.nixlore.dev> <74821.patch.fa169a8f0522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74821#discussion_r361845015
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/macaddr/default.nix b/pkgs/development/ocaml-modules/macaddr/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchurl, buildDunePackage, ocaml
> +, ppx_sexp_conv, sexplib

The `ocaml` and `sexplib` arguments are not used.
