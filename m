From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Sat, 16 Mar 2019 13:41:21 +0000
Message-ID: <57027.rc266201686@nixpkgs.nixlore.dev>
In-Reply-To: <57027.rc266194730@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev> <57027.rc266194730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#discussion_r266201686
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/apps/gnome-todo/default.nix b/pkgs/desktops/gnome-3/apps/gnome-todo/default.nix
> @@ -1,28 +1,67 @@
> -{ stdenv, fetchurl, meson, ninja, pkgconfig, python3, wrapGAppsHook
> -, gettext, gnome3, glib, gtk3, libpeas
> -, gnome-online-accounts, gsettings-desktop-schemas
> -, evolution-data-server, libxml2, libsoup, libical, librest, json-glib }:
> +{ stdenv

Right, really wish we had formatting rules and tooling to go with it.
