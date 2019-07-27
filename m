From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseview,pavucontrol-qt: use qt5.mkDerivation
Date: Sat, 27 Jul 2019 13:11:41 +0000
Message-ID: <65366.rc307964851@nixpkgs.nixlore.dev>
In-Reply-To: <65366.patch.92e3c785ce4a@nixpkgs.nixlore.dev>
References: <65366@nixpkgs.nixlore.dev> <65366.patch.92e3c785ce4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65366#discussion_r307964851
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/pulseview/default.nix b/pkgs/applications/science/electronics/pulseview/default.nix
> @@ -1,9 +1,9 @@
>  { stdenv, fetchurl, pkgconfig, cmake, glib, boost, libsigrok
>  , libsigrokdecode, libserialport, libzip, udev, libusb1, libftdi1, glibmm
> -, pcre, librevisa, python3, qtbase, qtsvg
> +, pcre, librevisa, python3, qt5, qtbase, qtsvg
>  }:
>  
> -stdenv.mkDerivation rec {
> +qt5.mkDerivation rec {

```suggestion
mkDerivation rec {
```
