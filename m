From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: switch to libav_12
Date: Tue, 17 Apr 2018 19:03:18 +0000
Message-ID: <38811.rc182192184@nixpkgs.nixlore.dev>
In-Reply-To: <38811.rc182094783@nixpkgs.nixlore.dev>
References: <38811@nixpkgs.nixlore.dev> <38811.rc182094783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38811#discussion_r182192184
X-GitHub-Login: Anton-Latukha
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

Ok.
Not my style, but I would do in community style to become consistent, on the next time.
I learn.
