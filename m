From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Galaxis: init at 1.9
Date: Sun, 28 May 2017 18:16:34 +0000
Message-ID: <26185.rc118846448@nixpkgs.nixlore.dev>
In-Reply-To: <26185.patch.d99335038410@nixpkgs.nixlore.dev>
References: <26185@nixpkgs.nixlore.dev> <26185.patch.d99335038410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26185#discussion_r118846448
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/galaxis/default.nix b/pkgs/games/galaxis/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "1.9";
> +
> +  src = fetchurl{
> +    url = "http://www.catb.org/~esr/galaxis/${name}.tar.gz";
> +    sha256 = "1dsypk5brfbc399pg4fk9myyh5yyln0ljl1aiqkypws8h4nsdphl";
> +  };
> +
> +  buildInputs =

Nitpick: Why is there a extra newline? IMO it does not improve readability.
