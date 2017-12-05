From: "frontsideair" <frontsideair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow: 0.59.0 -> 0.60.1
Date: Tue, 05 Dec 2017 06:52:17 +0000
Message-ID: <32312.rc154859281@nixpkgs.nixlore.dev>
In-Reply-To: <32312.rc154723151@nixpkgs.nixlore.dev>
References: <32312@nixpkgs.nixlore.dev> <32312.rc154723151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32312#discussion_r154859281
X-GitHub-Login: frontsideair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/flow/default.nix b/pkgs/development/tools/analysis/flow/default.nix
> @@ -1,24 +1,24 @@
> -{ stdenv, fetchFromGitHub, lib, ocaml, libelf, cf-private, CoreServices, findlib, camlp4, sedlex, ocamlbuild }:

I tried with `ocaml_lwt` and it worked fine too. Force pushed.
