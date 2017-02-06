From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: Refactor and introduce server module
Date: Mon, 06 Feb 2017 23:47:47 +0000
Message-ID: <17106.rc99714587@nixpkgs.nixlore.dev>
In-Reply-To: <17106@nixpkgs.nixlore.dev>
References: <17106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17106#discussion_r99714587
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -1,14 +1,14 @@
>  { stdenv, fetchFromGitHub, autoreconfHook, zlib, pkgconfig, libuuid }:
>  
>  stdenv.mkDerivation rec{
> -  version = "1.4.0";
> +  version = "1.5.0";

I guess this file was included by accident.
