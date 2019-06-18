From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: init at 2019.5
Date: Tue, 18 Jun 2019 21:04:35 +0000
Message-ID: <63420.rc295027690@nixpkgs.nixlore.dev>
In-Reply-To: <63420.r251308863@nixpkgs.nixlore.dev>
References: <63420@nixpkgs.nixlore.dev> <63420.r251308863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63420#discussion_r295027690
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad/default.nix b/pkgs/applications/networking/mullvad/default.nix
> @@ -0,0 +1,117 @@
> +{ stdenv, makeWrapper, fetchurl, dpkg
> +, alsaLib, atk, cairo, cups, dbus, expat, fontconfig, freetype
> +, gdk_pixbuf, glib, gnome2, nspr, nss, gtk3, gtk2, at-spi2-atk
> +, gsettings-desktop-schemas, gobject-introspection, wrapGAppsHook
> +, xorg, nghttp2
> +, libudev0-shim, glibc, curl, openssl, autoPatchelfHook

I'm seeing arguments here that aren't used, so we should remove them.
