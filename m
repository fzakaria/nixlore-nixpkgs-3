From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] infra-arcana: init at unstable-2019-04-22
Date: Mon, 13 May 2019 00:01:09 +0000
Message-ID: <61360.rc283161337@nixpkgs.nixlore.dev>
In-Reply-To: <61360.rc283136433@nixpkgs.nixlore.dev>
References: <61360@nixpkgs.nixlore.dev> <61360.rc283136433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61360#discussion_r283161337
X-GitHub-Login: lightbulbjim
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

I wasn't aware of the quoting guidelines, thanks! I updated it to the GitLab URL; I don't really have strong feelings either way.
