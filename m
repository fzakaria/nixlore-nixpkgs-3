From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sky: init at 2.1.7369
Date: Thu, 22 Nov 2018 09:58:48 +0000
Message-ID: <50911.rc235663405@nixpkgs.nixlore.dev>
In-Reply-To: <50911.patch.c1e95a3efb89@nixpkgs.nixlore.dev>
References: <50911@nixpkgs.nixlore.dev> <50911.patch.c1e95a3efb89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50911#discussion_r235663405
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/sky/default.nix b/pkgs/applications/networking/instant-messengers/sky/default.nix
> @@ -0,0 +1,76 @@
> +{ stdenv, fetchurl, file, lib, libX11, libXScrnSaver,
> +  gcc-unwrapped, libGL, qt5, SDL, libpulseaudio,
> +  libXrandr, libXext, libXcursor, libXinerama, libXi,
> +  ffmpeg-full, curl, sqlite, openssl_1_1_0,
> +  libuuid, openh264, libv4l, libxkbfile, libXv, zlib, libXmu,
> +  libXtst, libXdamage, pam, patchelfUnstable, libXfixes, libXrender, libjpeg_original
> +}:

[Standard style](https://nixos.org/nixpkgs/manual/#sec-syntax) is to have the commas at the beginning of lines, like this:

```nix
{ stdenv, fetchurl, file, lib, libX11, libXScrnSaver
, gcc-unwrapped, libGL, qt5, SDL, libpulseaudio …
```
