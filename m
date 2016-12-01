From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Darwin closed-source apps: init Steam, Spotify
Date: Thu, 01 Dec 2016 16:53:43 +0000
Message-ID: <20670.rc90488937@nixpkgs.nixlore.dev>
In-Reply-To: <20670.rc90416068@nixpkgs.nixlore.dev>
References: <20670@nixpkgs.nixlore.dev> <20670.rc90416068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20670#discussion_r90488937
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/darwin.nix b/pkgs/games/steam/darwin.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A digital distribution platform";
> +    homepage = http://store.steampowered.com/;
> +    license = licenses.unfreeRedistributable;
> +    platforms = platforms.darwin;
> +    maintainers = with maintainers; [ jagajaga ];

woops, I'll get rid of that.
