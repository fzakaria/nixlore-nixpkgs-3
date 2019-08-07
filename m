From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] OCaml build support: add oasis build system
Date: Wed, 07 Aug 2019 07:44:07 +0000
Message-ID: <65715.rc311410403@nixpkgs.nixlore.dev>
In-Reply-To: <65715.patch.b1f0e3ebc55e@nixpkgs.nixlore.dev>
References: <65715@nixpkgs.nixlore.dev> <65715.patch.b1f0e3ebc55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65715#discussion_r311410403
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/oasis.nix b/pkgs/build-support/ocaml/oasis.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, ocaml_oasis, ocaml, findlib, ocamlbuild }:
> +
> +{ name, version, buildInputs ? [], meta ? { platforms = ocaml.meta.platforms or []; },
> +  minimumOcamlVersion ? null,

OCaml is spelled with a capital ‘C’.
