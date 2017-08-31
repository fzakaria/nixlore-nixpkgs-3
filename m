From: "afrepues" <afrepues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: gmime3: init at 3.0.1
Date: Thu, 31 Aug 2017 19:27:26 +0000
Message-ID: <28796.rc136427071@nixpkgs.nixlore.dev>
In-Reply-To: <28796.rc136407688@nixpkgs.nixlore.dev>
References: <28796@nixpkgs.nixlore.dev> <28796.rc136407688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28796#discussion_r136427071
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

Saw that here too.
