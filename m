From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add jackline and (updated) ocaml-dependencies
Date: Thu, 03 Nov 2016 11:52:58 +0000
Message-ID: <20090.rc86327247@nixpkgs.nixlore.dev>
In-Reply-To: <20090.patch.d675e0d83279@nixpkgs.nixlore.dev>
References: <20090@nixpkgs.nixlore.dev> <20090.patch.d675e0d83279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20090#discussion_r86327247
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tls/default.nix b/pkgs/development/ocaml-modules/tls/default.nix
> @@ -0,0 +1,32 @@
> +{stdenv, buildOcaml, fetchFromGitHub, findlib, ocamlbuild, ocaml_oasis, ppx_tools, ppx_sexp_conv, result, x509, nocrypto, cstruct, lwt ? null}:

`null`
