From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel : init at 4.11.7
Date: Sat, 24 Aug 2019 15:06:31 +0000
Message-ID: <67357.rc317364570@nixpkgs.nixlore.dev>
In-Reply-To: <67357.rc317363793@nixpkgs.nixlore.dev>
References: <67357@nixpkgs.nixlore.dev> <67357.rc317363793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67357#discussion_r317364570
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
> @@ -0,0 +1,81 @@
> +{ stdenv, mkDerivation, fetchFromGitHub,
> +cmake, pkgconfig, glew, opencv3, libusb, libopus,
> +boost, qtbase, qtwebsockets, qtmultimedia, wrapQtAppsHook,
> +fftw, fftwFloat,
> +limesuite,
> +ocl-icd,
> +libpulseaudio, libav, libiio
> +}:

I'm just speaking out of experience as a somewhat experienced new packages contributor. Maintainers with write permissions to this repository are rather wishful as for the consistency of the expressions formatting in this repo. I'm just trying to save you some criticism which will probably come in the future so you'll be more ready when a high profile member will reach you.
