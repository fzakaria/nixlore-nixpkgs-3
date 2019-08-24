From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel : init at 4.11.7
Date: Sat, 24 Aug 2019 14:57:27 +0000
Message-ID: <67357.rc317363994@nixpkgs.nixlore.dev>
In-Reply-To: <67357.rc317363793@nixpkgs.nixlore.dev>
References: <67357@nixpkgs.nixlore.dev> <67357.rc317363793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67357#discussion_r317363994
X-GitHub-Login: alkeryn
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

Idk most package don't do that so i don't really get why (actually haven't seen a single one that does it), should i really ?
it seems like it would be harder to read, you tell me ^
