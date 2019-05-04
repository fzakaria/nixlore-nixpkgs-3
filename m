From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carla: init at 2.0.0
Date: Sat, 04 May 2019 06:15:03 +0000
Message-ID: <60346.rc280970806@nixpkgs.nixlore.dev>
In-Reply-To: <60346.patch.79b1a95200c9@nixpkgs.nixlore.dev>
References: <60346@nixpkgs.nixlore.dev> <60346.patch.79b1a95200c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60346#discussion_r280970806
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
> @@ -0,0 +1,71 @@
> +{ stdenv, fetchFromGitHub, alsaLib, file, fluidsynth, ffmpeg, fftw, jack2,
> +  liblo, libpulseaudio, libsndfile, makeWrapper, pkgconfig, python3,
> +  python3Packages, which, withFrontend ? true,

keep either python3 or python3Packages
