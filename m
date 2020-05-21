From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: add crowbar, enable crowbar tests
Date: Thu, 21 May 2020 19:37:24 +0000
Message-ID: <88475.rc428870134@nixpkgs.nixlore.dev>
In-Reply-To: <88475@nixpkgs.nixlore.dev>
References: <88475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88475#discussion_r428870134
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/afl-persistent/default.nix b/pkgs/development/ocaml-modules/afl-persistent/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, buildOcaml, fetchFromGitHub, ocaml, findlib, opam }:

`buildOcaml` is only useful if you package jane-street libraries for OCaml 4.02.
