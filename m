From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Lv2libs
Date: Wed, 02 Nov 2016 13:01:02 +0000
Message-ID: <20037.rc86135131@nixpkgs.nixlore.dev>
In-Reply-To: <20037.patch.5abcc7d22ad3@nixpkgs.nixlore.dev>
References: <20037@nixpkgs.nixlore.dev> <20037.patch.5abcc7d22ad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20037#discussion_r86135131
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/raul/default.nix b/pkgs/development/libraries/audio/raul/default.nix
> @@ -1,13 +1,13 @@
> -{ stdenv, fetchsvn, boost, gtk2, pkgconfig, python }:
> +{ stdenv, fetchgit, boost, gtk2, pkgconfig, python }:
>  
>  stdenv.mkDerivation rec {
> -  name = "raul-svn-${rev}";
> -  rev = "5675";
> +  name = "raul-git-${rev}";

unstable
