From: "afrepues" <afrepues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: gmime3: init at 3.0.1
Date: Thu, 31 Aug 2017 18:10:44 +0000
Message-ID: <28796.rc136408585@nixpkgs.nixlore.dev>
In-Reply-To: <28796.rc136407688@nixpkgs.nixlore.dev>
References: <28796@nixpkgs.nixlore.dev> <28796.rc136407688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28796#discussion_r136408585
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gmime/3.0.nix b/pkgs/development/libraries/gmime/3.0.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchurl, pkgconfig, glib, gpgme, zlib, libgpgerror, libidn, gobjectIntrospection }:
> +
> +stdenv.mkDerivation rec {
> +  # TODO: libidn support, PGP/MIME support, S/MIME support

Yes, probably should have said so in the description. From a birdview it seems to me that it should be working, all the dependencies are there at least. Do you see anything missing, or that could be taken away?
