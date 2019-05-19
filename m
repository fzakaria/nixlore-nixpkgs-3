From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flare: init at 1.10
Date: Sun, 19 May 2019 20:48:39 +0000
Message-ID: <61706.rc285397095@nixpkgs.nixlore.dev>
In-Reply-To: <61706.patch.784812cc5c2f@nixpkgs.nixlore.dev>
References: <61706@nixpkgs.nixlore.dev> <61706.patch.784812cc5c2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61706#discussion_r285397095
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/flare/game.nix b/pkgs/games/flare/game.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "1lfra4ww8za08vcgza2jvh3jrwi6zryk4ljyj32lpp9v4ws9hdh4";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Fantasy action RPG using the FLARE engine";
> +    homepage = "http://flarerpg.org/";

```suggestion
    homepage = "https://github.com/flareteam/flare-game";
```
