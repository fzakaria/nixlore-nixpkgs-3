From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flare: init at 1.10
Date: Sun, 19 May 2019 20:47:48 +0000
Message-ID: <61706.rc285397067@nixpkgs.nixlore.dev>
In-Reply-To: <61706.patch.784812cc5c2f@nixpkgs.nixlore.dev>
References: <61706@nixpkgs.nixlore.dev> <61706.patch.784812cc5c2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61706#discussion_r285397067
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/flare/engine.nix b/pkgs/games/flare/engine.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ SDL2 SDL2_image SDL2_mixer SDL2_ttf ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Free/Libre Action Roleplaying Engine";
> +    homepage = "http://flarerpg.org/";

```suggestion
    homepage = "https://github.com/flareteam/flare-engine";
```

Seems more correct to me.
