From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml-cstruct & ocaml-nocrypto update
Date: Sun, 06 Nov 2016 16:27:15 +0000
Message-ID: <20199.rc86690042@nixpkgs.nixlore.dev>
In-Reply-To: <20199.rc86688692@nixpkgs.nixlore.dev>
References: <20199@nixpkgs.nixlore.dev> <20199.rc86688692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20199#discussion_r86690042
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cstruct/default.nix b/pkgs/development/ocaml-modules/cstruct/default.nix
> @@ -1,20 +1,40 @@
> -{stdenv, writeText, fetchurl, ocaml, ocplib-endian, sexplib_p4, findlib,
> - async_p4 ? null, lwt ? null, camlp4}:
> +{stdenv, buildOcaml, fetchFromGitHub, writeText,
> + ocaml, ocplib-endian, sexplib, findlib, ounit, camlp4,

Yeah, I fixed it in the other PR, somehow I pull-requested the cstruct-update twice.
