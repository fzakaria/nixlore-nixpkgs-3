From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] janeStreet: 0.9.0 -> 0.10.0 [WIP]
Date: Sat, 03 Mar 2018 09:56:18 +0000
Message-ID: <35439.rc172012299@nixpkgs.nixlore.dev>
In-Reply-To: <35439.patch.39cb0d8dd4c3@nixpkgs.nixlore.dev>
References: <35439@nixpkgs.nixlore.dev> <35439.patch.39cb0d8dd4c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35439#discussion_r172012299
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/janePackage.nix b/pkgs/development/ocaml-modules/janestreet/janePackage.nix
> @@ -1,6 +1,6 @@
>  { stdenv, fetchFromGitHub, ocaml, jbuilder, findlib }:
>  
> -{ name, version ? "0.9.0", buildInputs ? [], hash, meta, ...}@args:
> +{ name, version ? "0.10.0", buildInputs ? [], hash, meta, ...}@args:
>  
>  if !stdenv.lib.versionAtLeast ocaml.version "4.03"

Did you test with 4.03 ? I think 4.04 or above is required.
