From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiality2, koboredux: init
Date: Wed, 23 Sep 2020 17:34:31 +0000
Message-ID: <85203.rc493769567@nixpkgs.nixlore.dev>
In-Reply-To: <85203.patch.130ce6de1c1b@nixpkgs.nixlore.dev>
References: <85203@nixpkgs.nixlore.dev> <85203.patch.130ce6de1c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85203#discussion_r493769567
X-GitHub-Login: timokau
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

This is missing the semi-colon at the end. Also the short description [should](https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes) end with a period.
