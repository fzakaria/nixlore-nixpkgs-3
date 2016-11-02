From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ingen: svn 5675 -> unstable 2016-10-29
Date: Wed, 02 Nov 2016 12:34:13 +0000
Message-ID: <20039.rc86130606@nixpkgs.nixlore.dev>
In-Reply-To: <20039.patch.c10d653ac53e@nixpkgs.nixlore.dev>
References: <20039@nixpkgs.nixlore.dev> <20039.patch.c10d653ac53e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20039#discussion_r86130606
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ganv/default.nix b/pkgs/development/libraries/ganv/default.nix
> @@ -1,16 +1,16 @@
> -{ stdenv, fetchsvn, graphviz, gtkmm2, pkgconfig, python }:
> +{ stdenv, fetchgit, graphviz, gtk2, gtkmm2, pkgconfig, python }:
>  
>  stdenv.mkDerivation rec {
> -  name = "ganv-svn-${rev}";
> -  rev = "5675";
> +  name = "ganv-git-${rev}";

git -> unstable
