From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireshark: 2.6.6 -> 3.0.1 [RDY]
Date: Sun, 03 Mar 2019 11:59:42 +0000
Message-ID: <56776.rc261863957@nixpkgs.nixlore.dev>
In-Reply-To: <56776.patch.a97e16e4ec45@nixpkgs.nixlore.dev>
References: <56776@nixpkgs.nixlore.dev> <56776.patch.a97e16e4ec45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56776#discussion_r261863957
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
> @@ -1,45 +1,42 @@
>  { stdenv, fetchurl, pkgconfig, pcre, perl, flex, bison, gettext, libpcap, libnl, c-ares
> -, gnutls, libgcrypt, libgpgerror, geoip, openssl, lua5, python, libcap, glib
> +, gnutls, libgcrypt, libgpgerror, geoip, openssl, lua5, python3, libcap, glib
>  , libssh, zlib, cmake, extra-cmake-modules, fetchpatch, makeWrapper
> -, withGtk ? false, gtk3 ? null, librsvg ? null, gsettings-desktop-schemas ? null, wrapGAppsHook ? null
> +, withGtk ? false, librsvg ? null, gsettings-desktop-schemas ? null, wrapGAppsHook ? null

Why not remove this line entirely?
