From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxengine-evo: init at 2.6.4
Date: Sun, 07 Jul 2019 06:31:39 +0000
Message-ID: <64408.rc300851726@nixpkgs.nixlore.dev>
In-Reply-To: <64408.r258611455@nixpkgs.nixlore.dev>
References: <64408@nixpkgs.nixlore.dev> <64408.r258611455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64408#discussion_r300851726
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nxengine/default.nix b/pkgs/games/nxengine/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    install -D nx $out/bin/nx
> +    install -D -m 444 font.ttf sprites.sif tilekey.dat $out/share/nx/
> +  '';
> +
> +  meta = {
> +    description = "A complete open-source clone/rewrite of the masterpiece jump-and-run platformer Doukutsu Monogatari (also known as Cave Story)";
> +    license = stdenv.lib.licenses.gpl3;
> +    homepage = http://nxengine.sourceforge.net/;

Please use quotes for the homepage if that's okay with you.
