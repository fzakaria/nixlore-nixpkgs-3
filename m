From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiality2, koboredux: init
Date: Wed, 23 Sep 2020 16:47:03 +0000
Message-ID: <85203.rc493740554@nixpkgs.nixlore.dev>
In-Reply-To: <85203.rc473947328@nixpkgs.nixlore.dev>
References: <85203@nixpkgs.nixlore.dev> <85203.rc473947328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85203#discussion_r493740554
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/koboredux/default.nix b/pkgs/games/koboredux/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    SDL2_image
> +    audiality2
> +  ];
> +
> +  meta = {
> +    description = "A frantic 80's style 2D shooter, inspired by the look and feel of 90's arcade cabinets" +
> +      optionalString (!useProprietaryAssets)
> +        " (This version replaces the official proprietary assets with placeholders. Consider installing \"koboredux\" instead)";

Reworked the description
