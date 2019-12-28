From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.conduit: 1.0.0 -> 1.4.0 and dependencies
Date: Sat, 28 Dec 2019 07:47:43 +0000
Message-ID: <74821.rc361782347@nixpkgs.nixlore.dev>
In-Reply-To: <74821.patch.ffdd1d7d2bff@nixpkgs.nixlore.dev>
References: <74821@nixpkgs.nixlore.dev> <74821.patch.ffdd1d7d2bff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74821#discussion_r361782347
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/conduit/default.nix b/pkgs/development/ocaml-modules/conduit/default.nix
> @@ -1,26 +1,26 @@
> -{ stdenv, fetchFromGitHub, buildDunePackage
> -, ppx_sexp_conv
> -, astring, ipaddr, uri
> +{ stdenv, fetchFromGitHub, buildDunePackage, ocaml

The `ocaml` parameter is never used.
