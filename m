From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashplayer: 29.0.0.171 -> 30.0.0.113
Date: Thu, 07 Jun 2018 22:03:20 +0000
Message-ID: <41645.rc193902373@nixpkgs.nixlore.dev>
In-Reply-To: <41645.patch.95aa3f4cc69c@nixpkgs.nixlore.dev>
References: <41645@nixpkgs.nixlore.dev> <41645.patch.95aa3f4cc69c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41645#discussion_r193902373
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/plugins.nix b/pkgs/applications/networking/browsers/chromium/plugins.nix
> @@ -98,12 +98,12 @@ let
> [...]
> -    version = "29.0.0.171";
> +    version = "30.0.0.113";
>  
>      src = fetchzip {
>        url = "https://fpdownload.adobe.com/pub/flashplayer/pdc/"
>            + "${version}/flash_player_ppapi_linux.x86_64.tar.gz";
> -      sha256 = "1j7w81wjfrpkir11m719jdahnbnw4sph448hs90hvai6rsn3imib";
> +      sha256 = "092fjp5znnc8mz6jh4nm9kswkhfr31v2l7kasr97f32rw9fksi9g";

Oops
