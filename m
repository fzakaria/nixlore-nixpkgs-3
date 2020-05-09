From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mindustry: init
Date: Sat, 09 May 2020 01:37:17 +0000
Message-ID: <85634.rc422438368@nixpkgs.nixlore.dev>
In-Reply-To: <85634.patch.90cb761dcae4@nixpkgs.nixlore.dev>
References: <85634@nixpkgs.nixlore.dev> <85634.patch.90cb761dcae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85634#discussion_r422438368
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/mindustry.nix b/nixos/modules/services/games/mindustry.nix
> @@ -0,0 +1,115 @@
> [...]
> +        '';
> +      };
> +      extraCommands = mkOption {
> +        type = types.listOf types.str;
> +        default = [ ];
> +        example = [ "playerlimit 8" "reloadmaps" ];
> +        description = ''
> +          Extra commands passed to mindustry-server.

A link to command options would be great here.
