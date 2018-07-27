From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: 1.24.0 -> 1.26.0
Date: Fri, 27 Jul 2018 15:25:59 +0000
Message-ID: <43681.rc205811884@nixpkgs.nixlore.dev>
In-Reply-To: <43681.patch.ed8fbbbfa958@nixpkgs.nixlore.dev>
References: <43681@nixpkgs.nixlore.dev> <43681.patch.ed8fbbbfa958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43681#discussion_r205811884
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/lightdm/default.nix b/pkgs/applications/display-managers/lightdm/default.nix
> @@ -1,34 +1,65 @@
> [...]
> -, qt4 ? null
> +{ stdenv, fetchFromGitHub, pam, pkgconfig, autoconf, automake, libtool, which
> +, libxcb, glib, libXdmcp, itstool, libxml2, intltool, libxklavier
> +, libgcrypt, audit, busybox, polkit
> +, accountsservice
> +, gtk-doc, gnome3
> +, gobjectIntrospection
> +, vala

Please collapse these on to fewer lines like  before.
