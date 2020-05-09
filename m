From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages-wasm: 1.0 -> 1.1
Date: Sat, 09 May 2020 14:34:28 +0000
Message-ID: <86803.rc422502809@nixpkgs.nixlore.dev>
In-Reply-To: <86803.rc419700956@nixpkgs.nixlore.dev>
References: <86803@nixpkgs.nixlore.dev> <86803.rc419700956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86803#discussion_r422502809
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/wasm/default.nix b/pkgs/development/ocaml-modules/wasm/default.nix
> @@ -1,19 +1,19 @@
>  { stdenv, fetchFromGitHub, ocaml, findlib, ocamlbuild }:
>  
>  if !stdenv.lib.versionAtLeast ocaml.version "4.02"
> - || stdenv.lib.versionAtLeast ocaml.version "4.08"
> + || stdenv.lib.versionAtLeast ocaml.version "4.10"

Done.
