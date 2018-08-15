From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Rygel
Date: Wed, 15 Aug 2018 15:46:04 +0000
Message-ID: <45045.rc210313945@nixpkgs.nixlore.dev>
In-Reply-To: <45045.patch.feb18af0609d@nixpkgs.nixlore.dev>
References: <45045@nixpkgs.nixlore.dev> <45045.patch.feb18af0609d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45045#discussion_r210313945
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/rygel/default.nix b/pkgs/desktops/gnome-3/core/rygel/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, fetchurl, pkgconfig, vala, gettext, libxml2, gobjectIntrospection, gtk-doc, wrapGAppsHook, glib, gssdp, gupnp, gupnp-av, gupnp-dlna, gst_all_1, libgee, libsoup, gtk3, libmediaart, sqlite, systemd, tracker, shared-mime-info, gnome3 }:

@jtojnar Maybe a line break?
