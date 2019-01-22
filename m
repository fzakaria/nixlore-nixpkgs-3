From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redshift: Install systemd user unit files
Date: Tue, 22 Jan 2019 20:32:32 +0000
Message-ID: <54480.rc249949030@nixpkgs.nixlore.dev>
In-Reply-To: <54480.patch.4297e589d28f@nixpkgs.nixlore.dev>
References: <54480@nixpkgs.nixlore.dev> <54480.patch.4297e589d28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54480#discussion_r249949030
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv, fetchFromGitHub, autoconf, automake, gettext, intltool
>  , libtool, pkgconfig, wrapGAppsHook, wrapPython, gobject-introspection
> -, gtk3, python, pygobject3, hicolor-icon-theme, pyxdg
> +, gtk3, python, pygobject3, hicolor-icon-theme, pyxdg, systemd

Why does it need `systemd` as a dependency just to install some .ini files?
