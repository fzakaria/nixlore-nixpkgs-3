From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add options for QuickSync and libaom AV1
Date: Tue, 28 Sep 2021 18:17:53 +0000
Message-ID: <72941.rc717848120@nixpkgs.nixlore.dev>
In-Reply-To: <72941.rc429495248@nixpkgs.nixlore.dev>
References: <72941@nixpkgs.nixlore.dev> <72941.rc429495248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72941#discussion_r717848120
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -163,6 +169,8 @@ stdenv.mkDerivation rec {
>      bzip2 fontconfig freetype gnutls libiconv lame libass libogg libssh libtheora
>      libvdpau libvorbis lzma soxr x264 x265 xvidcore zlib libopus speex nv-codec-headers
>    ] ++ optional openglSupport libGLU_combined
> +    ++ optional libmfxSupport intel-media-sdk
> +    ++ optional vpxSupport libaom

sorry just seeing this now since your comment happened after the merge. I think you may be right but I can't remember off hand, but it's highly likely to be a typo.
