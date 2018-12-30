From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] frogatto: init at 0.0.2018-12-09
Date: Sun, 30 Dec 2018 00:29:50 +0000
Message-ID: <52989.rc244521431@nixpkgs.nixlore.dev>
In-Reply-To: <52989.rc244497256@nixpkgs.nixlore.dev>
References: <52989@nixpkgs.nixlore.dev> <52989.rc244497256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52989#discussion_r244521431
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/frogatto/default.nix b/pkgs/games/frogatto/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    categories = "Application;Game;ArcadeGame;";
> +  };
> +in buildEnv rec {
> +  name = "frogatto-${version}";
> +  version = "unstable-2018-12-18";
> +
> +  buildInputs = [ makeWrapper ];
> +  paths = [ engine data desktopItem ];

Can you recommend any other package to look at?
