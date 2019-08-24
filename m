From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel : init at 4.11.7
Date: Sat, 24 Aug 2019 15:31:28 +0000
Message-ID: <67357.rc317365269@nixpkgs.nixlore.dev>
In-Reply-To: <67357.rc317363793@nixpkgs.nixlore.dev>
References: <67357@nixpkgs.nixlore.dev> <67357.rc317363793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67357#discussion_r317365269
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

It's OK, this community is very friendly and the maintainers are very gentle and it's very hard to insult / hurt people's feelings in this manner. See [this](https://discourse.nixos.org/t/why-not-use-yaml-for-configuration-and-package-declaration/1333/20) as an evidence I like to exemplify.

It's just very hard with so much work to be done for things to be consistent so I'm just trying to help. Actually, as we speak, I'm having a [discussion about consistency in regard to Python 2/3](https://github.com/NixOS/nixpkgs/pull/67233#discussion_r317353914) since I'm not sure what's the best way to go in this sense.
