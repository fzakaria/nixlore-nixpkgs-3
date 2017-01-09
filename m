From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: 0.91 -> 0.92
Date: Mon, 09 Jan 2017 09:23:19 +0000
Message-ID: <21765.rc95120717@nixpkgs.nixlore.dev>
In-Reply-To: <21765.patch.67573c942e7b@nixpkgs.nixlore.dev>
References: <21765@nixpkgs.nixlore.dev> <21765.patch.67573c942e7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21765#discussion_r95120717
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -2,45 +2,24 @@
> [...]
> -  name = "inkscape-0.91";
> +  name = "inkscape-0.92";
>  
>    src = fetchurl {
> -    url = "https://inkscape.global.ssl.fastly.net/media/resources/file/"
> -        + "${name}.tar.bz2";
> -    sha256 = "06ql3x732x2rlnanv0a8aharsnj91j5kplksg574090rks51z42d";
> +    url = "https://inkscape.org/gallery/item/10552/${name}.0.tar.bz2";

Maybe just ignore the marketing, and call the version is `0.92.0`?
