From: "jonafato" <jonafato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corebird: init at 1.3.1
Date: Fri, 16 Sep 2016 22:13:56 +0000
Message-ID: <18651.rc79260018@nixpkgs.nixlore.dev>
In-Reply-To: <18651.rc79112260@nixpkgs.nixlore.dev>
References: <18651@nixpkgs.nixlore.dev> <18651.rc79112260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18651#discussion_r79260018
X-GitHub-Login: jonafato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/corebird/default.nix b/pkgs/applications/networking/corebird/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchurl, gtk3, json_glib, sqlite, libsoup, gettext, vala_0_32
> +, automake, autoconf, libtool, pkgconfig, gnome3, gst_all_1, wrapGAppsHook }:
> +
> +stdenv.mkDerivation rec {
> +  version = "1.3.1";
> +  name = "corebird-${version}";
> +
> +  src = fetchurl {

Updated, thanks!
