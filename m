From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add jackline and (updated) ocaml-dependencies
Date: Thu, 03 Nov 2016 12:33:01 +0000
Message-ID: <20090.rc86332371@nixpkgs.nixlore.dev>
In-Reply-To: <20090.rc86324077@nixpkgs.nixlore.dev>
References: <20090@nixpkgs.nixlore.dev> <20090.rc86324077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20090#discussion_r86332371
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cstruct/default.nix b/pkgs/development/ocaml-modules/cstruct/default.nix
> @@ -1,20 +1,29 @@
> -{stdenv, writeText, fetchurl, ocaml, ocplib-endian, sexplib_p4, findlib,
> - async_p4 ? null, lwt ? null, camlp4}:
> +{stdenv, buildOcaml, fetchFromGitHub, writeText, ocaml, ocplib-endian, sexplib_p4, findlib,
> + async_p4 ? null, lwt ? null, camlp4, ppx_tools ? null}:

Good point
