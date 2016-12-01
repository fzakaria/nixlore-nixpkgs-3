From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Darwin closed-source apps: init Steam, Spotify
Date: Thu, 01 Dec 2016 10:08:28 +0000
Message-ID: <20670.rc90416068@nixpkgs.nixlore.dev>
In-Reply-To: <20670.patch.ab028dfadec7@nixpkgs.nixlore.dev>
References: <20670@nixpkgs.nixlore.dev> <20670.patch.ab028dfadec7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20670#discussion_r90416068
X-GitHub-Login: ghost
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

Are you sure that @jagajaga has an interest in maintaining Steam for Darwin platform?
