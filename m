From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akira-unstable: init at 2019-10-12
Date: Thu, 28 Nov 2019 19:35:05 +0000
Message-ID: <74332.rc351912580@nixpkgs.nixlore.dev>
In-Reply-To: <74332.rc351844101@nixpkgs.nixlore.dev>
References: <74332@nixpkgs.nixlore.dev> <74332.rc351844101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74332#discussion_r351912580
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/akira/default.nix b/pkgs/applications/graphics/akira/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, lib, fetchFromGitHub
> +, desktop-file-utils, meson, ninja, pkgconfig, vala_0_40, wrapGAppsHook
> +, appstream-glib, cairo, glib, goocanvas2, gtk3, gtksourceview3
> +, json-glib, libarchive, libgee, libxml2, pantheon, python3 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "akira";

pname is used by repology to identify a given package. "akira-unstable" would be a different package entirely
