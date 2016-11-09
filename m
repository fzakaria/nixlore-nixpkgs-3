From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simplenote: init at 1.0.6
Date: Wed, 09 Nov 2016 15:48:21 +0000
Message-ID: <20265.rc87217914@nixpkgs.nixlore.dev>
In-Reply-To: <20265.patch.45573369416d@nixpkgs.nixlore.dev>
References: <20265@nixpkgs.nixlore.dev> <20265.patch.45573369416d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20265#discussion_r87217914
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/simplenote/default.nix b/pkgs/applications/misc/simplenote/default.nix
> @@ -0,0 +1,55 @@
> +{ fetchurl, stdenv, lib, zlib, glib, alsaLib, dbus, gtk2, atk, pango, freetype, fontconfig
> +, libgnome_keyring3, gdk_pixbuf, gvfs, cairo, cups, expat, libgpgerror, nspr
> +, nss, xorg, libcap, systemd, libnotify ,libXScrnSaver, pkgs }:

`s/ ,/, /`

don't pass `pkgs` in, better use `gnome3`
