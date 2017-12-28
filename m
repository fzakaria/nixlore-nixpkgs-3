From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhttpseverywhere: 0.4.5 -> 0.6.5
Date: Thu, 28 Dec 2017 15:55:56 +0000
Message-ID: <30352.rc158962662@nixpkgs.nixlore.dev>
In-Reply-To: <30352.rc153927102@nixpkgs.nixlore.dev>
References: <30352@nixpkgs.nixlore.dev> <30352.rc153927102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30352#discussion_r158962662
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhttpseverywhere/default.nix b/pkgs/development/libraries/libhttpseverywhere/default.nix
> @@ -1,24 +1,33 @@
> -{stdenv, fetchurl, gnome3, glib, json_glib, libxml2, libarchive, libsoup, gobjectIntrospection, meson, ninja, pkgconfig,  valadoc}:
> +{stdenv, fetchurl, gnome3, glib, json_glib, libarchive, libsoup, gobjectIntrospection, meson, ninja, pkgconfig,  valadoc}:

Since [Vala 0.38.0](https://wiki.gnome.org/Projects/Vala/Release#Vala_0.38.0)
