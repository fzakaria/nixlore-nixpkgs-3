From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] infra-arcana: init at unstable-2019-04-22
Date: Sun, 12 May 2019 13:32:28 +0000
Message-ID: <61360.rc283137105@nixpkgs.nixlore.dev>
In-Reply-To: <61360.patch.9b7532a79bdb@nixpkgs.nixlore.dev>
References: <61360@nixpkgs.nixlore.dev> <61360.patch.9b7532a79bdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61360#discussion_r283137105
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/infra-arcana/default.nix b/pkgs/games/infra-arcana/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    Comment=A Roguelike set in the early 20th century
> +    Icon=infra-arcana
> +    Exec=infra-arcana
> +    Terminal=false
> +    StartupWMClass=.infra-arcana-wrapped
> +    Categories=Game;AdventureGame;
> +    EOF
> +  '';

You could have use makeDesktopItem
