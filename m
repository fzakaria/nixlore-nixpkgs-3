From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnused: 4.2.2 -> 4.3
Date: Wed, 04 Jan 2017 23:03:15 +0000
Message-ID: <21646.rc94684147@nixpkgs.nixlore.dev>
In-Reply-To: <21646.patch.4e4c3b021b33@nixpkgs.nixlore.dev>
References: <21646@nixpkgs.nixlore.dev> <21646.patch.4e4c3b021b33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21646#discussion_r94684147
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gnused/default.nix b/pkgs/tools/text/gnused/default.nix
> @@ -1,11 +1,11 @@
>  { stdenv, fetchurl }:
>  
>  stdenv.mkDerivation {
> -  name = "gnused-4.2.2";
> +  name = "gnused-4.3";
>  
>    src = fetchurl {
>      url = mirror://gnu/sed/sed-4.2.2.tar.bz2;

The URL isn't updated!
