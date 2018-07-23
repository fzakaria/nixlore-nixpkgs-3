From: "trizinix" <trizinix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] revelation: init at 0.4.14
Date: Mon, 23 Jul 2018 21:31:55 +0000
Message-ID: <44022.rc204560663@nixpkgs.nixlore.dev>
In-Reply-To: <44022.rc204545121@nixpkgs.nixlore.dev>
References: <44022@nixpkgs.nixlore.dev> <44022.rc204545121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44022#discussion_r204560663
X-GitHub-Login: trizinix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/revelation/default.nix b/pkgs/applications/misc/revelation/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, fetchurl, pkgconfig, python2Packages, gnome2, intltool }:
> +
> +stdenv.mkDerivation rec {
> +  name = "revelation-${version}";
> +  version = "0.4.14";
> +
> +  src = fetchurl {
> +    url = https://bitbucket.org/erikg/revelation/downloads/revelation-0.4.14.tar.bz2;

fixed
