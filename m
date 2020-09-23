From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiality2, koboredux: init
Date: Wed, 23 Sep 2020 17:41:05 +0000
Message-ID: <85203.rc493773336@nixpkgs.nixlore.dev>
In-Reply-To: <85203.rc493769567@nixpkgs.nixlore.dev>
References: <85203@nixpkgs.nixlore.dev> <85203.rc493769567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85203#discussion_r493773336
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/koboredux/default.nix b/pkgs/games/koboredux/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  buildInputs = [
> +    SDL2
> +    SDL2_image
> +    audiality2
> +  ];
> +
> +  meta = {
> +    description = "A frantic 80's style 2D shooter, similar to XKobo and Kobo Deluxe" +

Fixed the semicolon.

From your link:

> **Don’t** include a period at the end
