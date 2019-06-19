From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.mdx: init at 1.4.0; ocamlPackages.printbox: init at 0.2
Date: Wed, 19 Jun 2019 13:08:30 +0000
Message-ID: <63446.rc295286687@nixpkgs.nixlore.dev>
In-Reply-To: <63446.rc295148002@nixpkgs.nixlore.dev>
References: <63446@nixpkgs.nixlore.dev> <63446.rc295148002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63446#discussion_r295286687
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mdx/default.nix b/pkgs/development/ocaml-modules/mdx/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, buildDunePackage, astring, cmdliner, cppo, fmt, logs, lwt4, ocaml-migrate-parsetree, pandoc, re }:
> +
> +buildDunePackage rec {
> +  pname = "mdx";
> +  version = "1.4.0";
> +
> +  minimumOCamlVersion = "4.02.3";

> Maybe this lower-bound should be raised.

Done
