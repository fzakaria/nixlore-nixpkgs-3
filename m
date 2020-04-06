From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] guvcview: fix gsettings filechooser errors
Date: Mon, 06 Apr 2020 07:50:40 +0000
Message-ID: <84449.rc403892632@nixpkgs.nixlore.dev>
In-Reply-To: <84449.patch.59588b68cd18@nixpkgs.nixlore.dev>
References: <84449@nixpkgs.nixlore.dev> <84449.patch.59588b68cd18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84449#discussion_r403892632
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/guvcview/default.nix b/pkgs/os-specific/linux/guvcview/default.nix
> @@ -1,5 +1,5 @@
>  { config, stdenv, fetchurl, intltool, pkgconfig
> -, gtk3, portaudio, SDL2, ffmpeg, udev, libusb1, libv4l, alsaLib, gsl
> +, gtk3-x11, portaudio, SDL2, ffmpeg, udev, libusb1, libv4l, alsaLib, gsl, wrapGAppsHook

why do we have to use gtk3-x11?
