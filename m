From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CVE-2018-5146 updates (libvorbis & tremor)
Date: Sat, 17 Mar 2018 19:09:26 +0000
Message-ID: <37267.rc175267184@nixpkgs.nixlore.dev>
In-Reply-To: <37267.rc175266598@nixpkgs.nixlore.dev>
References: <37267@nixpkgs.nixlore.dev> <37267.rc175266598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37267#discussion_r175267184
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tremor/default.nix b/pkgs/development/libraries/tremor/default.nix
> @@ -1,12 +1,12 @@
> -{ stdenv, fetchsvn, autoreconfHook, pkgconfig, libogg }:
> +{ stdenv, fetchgit, autoreconfHook, pkgconfig, libogg }:
>  
>  stdenv.mkDerivation rec {
> -  name = "tremor-svn-${src.rev}";
> +  name = "tremor-git-${src.rev}";

Also, it seems like some people call this libtremor https://repology.org/metapackage/tremor/versions
