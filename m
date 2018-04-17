From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: switch to libav_12
Date: Tue, 17 Apr 2018 14:33:22 +0000
Message-ID: <38811.rc182094783@nixpkgs.nixlore.dev>
In-Reply-To: <38811.patch.f0b4978da303@nixpkgs.nixlore.dev>
References: <38811@nixpkgs.nixlore.dev> <38811.patch.f0b4978da303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38811#discussion_r182094783
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -43,12 +45,13 @@ stdenv.mkDerivation rec {
>      fribidi fontconfig freetype jansson zlib
>      libass libiconv libsamplerate libxml2 bzip2
>      libogg libopus libtheora libvorbis libdvdcss a52dec libmkv
> -    lame ffmpeg libdvdread libdvdnav libbluray mp4v2 mpeg2dec x264 x265 libvpx
> -  ] ++ (lib.optionals useGtk [
> +    lame ffmpeg libdvdread libdvdnav libbluray mp4v2 mpeg2dec x264 x265 libvpx]

We keep spaces around items in a list.
