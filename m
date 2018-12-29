From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] frogatto: init at 0.0.2018-12-09
Date: Sat, 29 Dec 2018 15:12:58 +0000
Message-ID: <52989.rc244496044@nixpkgs.nixlore.dev>
In-Reply-To: <52989.rc244438031@nixpkgs.nixlore.dev>
References: <52989@nixpkgs.nixlore.dev> <52989.rc244438031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52989#discussion_r244496044
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/frogatto/default.nix b/pkgs/games/frogatto/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    icon = "${data}/share/frogatto/modules/frogatto/images/os/frogatto-icon.png";
> +    comment = description;
> +    desktopName = "Frogatto";
> +    genericName = "frogatto";
> +    categories = "Application;Game;ArcadeGame;";
> +  };
> +  version = "0.0.2018-12-09";
> +in buildEnv rec {

I looked at the `zeroad` package which links its data/engine packages like this.
