From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel : init at 4.11.7
Date: Sat, 24 Aug 2019 14:54:40 +0000
Message-ID: <67357.rc317363793@nixpkgs.nixlore.dev>
In-Reply-To: <67357.patch.a98de94a13bd@nixpkgs.nixlore.dev>
References: <67357@nixpkgs.nixlore.dev> <67357.patch.a98de94a13bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67357#discussion_r317363793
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

Could you please give every argument a dedicated line? it's easier to read this way and it's a common best-practice.
