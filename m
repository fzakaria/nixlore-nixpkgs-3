From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kodi v18 with InputStream Adaptive
Date: Tue, 19 Feb 2019 12:55:58 +0000
Message-ID: <49445.rc258025901@nixpkgs.nixlore.dev>
In-Reply-To: <49445.patch.bcb57f6c571e@nixpkgs.nixlore.dev>
References: <49445@nixpkgs.nixlore.dev> <49445.patch.bcb57f6c571e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49445#discussion_r258025901
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/default.nix b/pkgs/applications/video/kodi/default.nix
> @@ -72,9 +69,9 @@ let
>  
>    ffmpeg = kodiDependency rec {
>      name    = "FFmpeg";
> -    version = "3.1.11";
> -    rev     = "${version}-${rel}-17.5"; # TODO: change 17.5 back to ${kodiVersion}
> -    sha256  = "0nc4sb6v1g3l11v9h5l9n44a8r40186rcbp2xg5c7vg6wcpjid13";
> +    version = "4.0.3";
> +    rev     = "${version}-${rel}-RC5";

Is this still correct?
