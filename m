From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] infra-arcana: init at unstable-2019-04-22
Date: Sun, 12 May 2019 13:14:01 +0000
Message-ID: <61360.rc283136433@nixpkgs.nixlore.dev>
In-Reply-To: <61360.patch.9b7532a79bdb@nixpkgs.nixlore.dev>
References: <61360@nixpkgs.nixlore.dev> <61360.patch.9b7532a79bdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61360#discussion_r283136433
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/infra-arcana/default.nix b/pkgs/games/infra-arcana/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    StartupWMClass=.infra-arcana-wrapped
> +    Categories=Game;AdventureGame;
> +    EOF
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A Roguelike set in the early 20th century";
> +    homepage = https://sites.google.com/site/infraarcana;

I can't go to this homepage (google sh*t) , and you have to use quoted url to follow new guideline. "https://gitlab.com/martin-tornqvist/ia/" seems a better option for me.
