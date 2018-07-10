From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperrogue: init at 10.4j
Date: Tue, 10 Jul 2018 21:38:38 +0000
Message-ID: <43302.rc201503859@nixpkgs.nixlore.dev>
In-Reply-To: <43302.rc201500274@nixpkgs.nixlore.dev>
References: <43302@nixpkgs.nixlore.dev> <43302.rc201500274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43302#discussion_r201503859
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hyperrogue/default.nix b/pkgs/games/hyperrogue/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  CPPFLAGS = "-I${SDL.dev}/include/SDL";
> +
> +  buildInputs = [ autoreconfHook SDL SDL_ttf SDL_gfx SDL_mixer libpng glew];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://www.roguetemple.com/z/hyper/";

done
