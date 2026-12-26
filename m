From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: fix ffmpeg build
Date: Sat, 26 Dec 2026 14:29:33 +0000
Message-ID: <607442.rc5061024683@nixpkgs.nixlore.dev>
In-Reply-To: <607442.rc5060724008@nixpkgs.nixlore.dev>
References: <607442@nixpkgs.nixlore.dev> <607442.rc5060724008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607442#discussion_r5061024683
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handbrake/package.nix b/pkgs/by-name/ha/handbrake/package.nix
> @@ -152,7 +152,7 @@ let
>        "${src}/contrib/ffmpeg/A22-fix-d3d11-static-pool-size-error.patch"
>        "${src}/contrib/ffmpeg/A23-movenc-set-the-chapters-track-language-to-the-same-a.patch"
>        "${src}/contrib/ffmpeg/A24-movenc-use-version-2-audio-descriptor-for-2-channels.patch"
> -      "${src}/contrib/ffmpeg/A26-avformat-movenc-fix-mov_create_dvd_sub_decoder_speci.patch"
> +      # "${src}/contrib/ffmpeg/A26-avformat-movenc-fix-mov_create_dvd_sub_decoder_speci.patch" # included in ffmpeg 8.1.4

Sure, wasn’t sure what the preference was when the patch is still in Handbrake src. Amended and pushed.
