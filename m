From: "kylesferrazza" <kylesferrazza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] denemo: add WrapGAppsHook
Date: Fri, 15 Nov 2019 00:49:51 +0000
Message-ID: <72903.rc346618483@nixpkgs.nixlore.dev>
In-Reply-To: <72903.rc345247846@nixpkgs.nixlore.dev>
References: <72903@nixpkgs.nixlore.dev> <72903.rc345247846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72903#discussion_r346618483
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/denemo/default.nix b/pkgs/applications/audio/denemo/default.nix
> @@ -2,7 +2,7 @@
>  , libjack2, gettext, intltool, guile_2_0, lilypond
>  , glib, libxml2, librsvg, libsndfile, aubio
>  , gtk3, gtksourceview, evince, fluidsynth, rubberband
> -, portaudio, portmidi, fftw, makeWrapper }:
> +, portaudio, portmidi, fftw, makeWrapper, wrapGAppsHook }:

fixed.
