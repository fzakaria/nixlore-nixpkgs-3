From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ultrastardx: 2017.8.0 -> 2019-01-07
Date: Thu, 09 Jan 2020 17:04:16 +0000
Message-ID: <77365.rc364856947@nixpkgs.nixlore.dev>
In-Reply-To: <77365.rc364763854@nixpkgs.nixlore.dev>
References: <77365@nixpkgs.nixlore.dev> <77365.rc364763854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77365#discussion_r364856947
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ultrastardx/default.nix b/pkgs/games/ultrastardx/default.nix
> @@ -7,26 +7,24 @@ let
> [...]
> -    sqlite lua zlib libX11 libGLU libGL ffmpeg
> +    lua sqlite zlib libX11 libGLU libGL ffmpeg
>    ];
>  
>  in stdenv.mkDerivation rec {
>    pname = "ultrastardx";
> -  version = "2017.8.0";
> +  version = "07012019";

should be fine now
