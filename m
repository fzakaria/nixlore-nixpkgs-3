From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boohu: init at 0.10.0
Date: Tue, 02 Oct 2018 23:37:41 +0000
Message-ID: <47381.rc222144162@nixpkgs.nixlore.dev>
In-Reply-To: <47381.patch.af08956950a3@nixpkgs.nixlore.dev>
References: <47381@nixpkgs.nixlore.dev> <47381.patch.af08956950a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47381#discussion_r222144162
X-GitHub-Login: kalbasit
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

@freepotion this is a Go app, shouldn't be working on Mac as well? Maybe you should put `platforms.unix` here?
