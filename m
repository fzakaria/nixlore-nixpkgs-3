From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnotify: 0.7.7 -> 0.7.8
Date: Mon, 08 Apr 2019 10:17:19 +0000
Message-ID: <59074.rc272975941@nixpkgs.nixlore.dev>
In-Reply-To: <59074.patch.f1ad53b26790@nixpkgs.nixlore.dev>
References: <59074@nixpkgs.nixlore.dev> <59074.patch.f1ad53b26790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59074#discussion_r272975941
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnotify/default.nix b/pkgs/development/libraries/libnotify/default.nix
> @@ -1,20 +1,18 @@
> -{ stdenv, fetchurl, pkgconfig, autoreconfHook
> +{ stdenv, fetchurl, meson, ninja, pkgconfig
>  , glib, gdk_pixbuf, gobject-introspection }:

```suggestion
, glib, gdk_pixbuf, gobject-introspection, gnome3 }:
```
