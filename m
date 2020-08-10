From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rss-bridge: init at 2020-02-26
Date: Mon, 10 Aug 2020 15:56:08 +0000
Message-ID: <81467.rc468009818@nixpkgs.nixlore.dev>
In-Reply-To: <81467.patch.ca64913facca@nixpkgs.nixlore.dev>
References: <81467@nixpkgs.nixlore.dev> <81467.patch.ca64913facca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81467#discussion_r468009818
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/rss-bridge/default.nix b/pkgs/servers/web-apps/rss-bridge/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    cp -R ./* $out
> +  '';
> +
> +  meta = with lib; {
> +    description = "The RSS feed for websites missing it";
> +    homepage = "https://github.com/RSS-Bridge/rss-bridge";
> +    license = licenses.unlicense;
> +    maintainers = with maintainers; [ dawidsowa ];

`platforms` is missing
