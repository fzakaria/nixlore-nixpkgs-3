From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boohu: init at 0.10.0
Date: Wed, 03 Oct 2018 00:06:03 +0000
Message-ID: <47381.rc222148676@nixpkgs.nixlore.dev>
In-Reply-To: <47381.rc222144162@nixpkgs.nixlore.dev>
References: <47381@nixpkgs.nixlore.dev> <47381.rc222144162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47381#discussion_r222148676
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/boohu/default.nix b/pkgs/games/boohu/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +      Break Out Of Hareka's Underground (Boohu) is a roguelike game mainly
> +      inspired from DCSS and its tavern, with some ideas from Brogue, but
> +      aiming for very short games, almost no character building, and a
> +      simplified inventory.
> +    '';
> +    homepage = https://download.tuxfamily.org/boohu/index.html;
> +    license = licenses.isc;
> +    platforms = platforms.linux;

 Done! Although I don't use a Mac, so I can't fully test the result.
