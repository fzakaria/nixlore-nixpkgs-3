From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] transcribe: 8.40 -> 8.72
Date: Wed, 14 Nov 2018 22:41:00 +0000
Message-ID: <50337.rc233649330@nixpkgs.nixlore.dev>
In-Reply-To: <50337.patch.3262551f98b3@nixpkgs.nixlore.dev>
References: <50337@nixpkgs.nixlore.dev> <50337.patch.3262551f98b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50337#discussion_r233649330
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/transcribe/default.nix b/pkgs/applications/audio/transcribe/default.nix
> @@ -1,33 +1,31 @@
> -{ stdenv, fetchzip, lib, makeWrapper, alsaLib, atk, cairo, gdk_pixbuf
> -, glib, gst-ffmpeg, gst-plugins-bad, gst-plugins-base
> -, gst-plugins-good, gst-plugins-ugly, gstreamer, gtk2, libSM, libX11
> -, libpng12, pango, zlib }:
> +{ stdenv, fetchzip, lib, wrapGAppsHook, alsaLib, atk, cairo, gdk_pixbuf
> +, glib, gst_all_1,  gtk3, libSM, libX11 , libpng12, pango, zlib }:

there's whitespace here at `libX11`
