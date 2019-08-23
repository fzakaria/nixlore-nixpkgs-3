From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adoptopenjdk-icedtea-web: rename from icedtea_web
Date: Fri, 23 Aug 2019 20:12:23 +0000
Message-ID: <67214.rc317285897@nixpkgs.nixlore.dev>
In-Reply-To: <67214.rc316462267@nixpkgs.nixlore.dev>
References: <67214@nixpkgs.nixlore.dev> <67214.rc316462267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67214#discussion_r317285897
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/adoptopenjdk-icedtea-web/default.nix b/pkgs/development/compilers/adoptopenjdk-icedtea-web/default.nix
> @@ -1,14 +1,14 @@
>  { stdenv, fetchFromGitHub, cargo, rustc, autoreconfHook, jdk, glib, xulrunner, zip, pkgconfig, npapi_sdk, bash, bc }:
>  
>  stdenv.mkDerivation rec {
> -  name = "icedtea-web-${version}";
> +  name = "adoptopenjdk-icedtea-web";

Thanks for the pointer!
