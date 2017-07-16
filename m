From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 59.0.3071.109 -> 59.0.3071.115
Date: Sun, 16 Jul 2017 10:34:51 +0000
Message-ID: <27399.rc127603739@nixpkgs.nixlore.dev>
In-Reply-To: <27399.patch.cc583b75fb42@nixpkgs.nixlore.dev>
References: <27399@nixpkgs.nixlore.dev> <27399.patch.cc583b75fb42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27399#discussion_r127603739
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -57,7 +60,7 @@ let
>      in attrs: concatStringsSep " " (attrValues (mapAttrs toFlag attrs));
>  
>    gnSystemLibraries = [
> -    "flac" "libwebp" "snappy" "yasm"
> +    "ffmpeg" "flac" "harfbuzz-ng" "libwebp" "libxslt" "yasm" "snappy" # "libpng" "libjpeg"

`libpng` and `libjpeg` is not yet integrated?
