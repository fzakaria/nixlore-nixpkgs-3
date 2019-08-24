From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: 0.3.3 -> 0.4.3
Date: Sat, 24 Aug 2019 20:22:03 +0000
Message-ID: <67408.rc317373338@nixpkgs.nixlore.dev>
In-Reply-To: <67408.patch.62b75df413f5@nixpkgs.nixlore.dev>
References: <67408@nixpkgs.nixlore.dev> <67408.patch.62b75df413f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67408#discussion_r317373338
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/evcxr/default.nix b/pkgs/development/interpreters/evcxr/default.nix
> @@ -1,21 +1,20 @@
> -{ cargo, fetchFromGitHub, makeWrapper, pkgconfig, rustPlatform, stdenv, gcc, Security }:
> +{ cargo, fetchFromGitHub, makeWrapper, pkgconfig, rustPlatform, stdenv, gcc, Security, zeromq }:
>  
>  rustPlatform.buildRustPackage rec {
>    name = "evcxr-${version}";

pname?
