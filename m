From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluez: 5.50 -> 5.52
Date: Wed, 04 Dec 2019 19:37:21 +0000
Message-ID: <74995.rc353942498@nixpkgs.nixlore.dev>
In-Reply-To: <74995.patch.83655d69937f@nixpkgs.nixlore.dev>
References: <74995@nixpkgs.nixlore.dev> <74995.patch.83655d69937f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74995#discussion_r353942498
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -1,49 +1,36 @@
> -{ stdenv, fetchurl, pkgconfig, dbus, glib, alsaLib,
> -  python3, readline, udev, libical, systemd, fetchpatch,
> -  enableWiimote ? false, enableMidi ? false, enableSixaxis ? false }:
> +{ stdenv, lib, fetchurl, pkgconfig, dbus, glib, alsaLib,

And here. nixpkgs-fmt can help.
