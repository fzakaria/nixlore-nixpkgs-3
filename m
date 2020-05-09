From: "Oro" <Oro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mindustry: init
Date: Sat, 09 May 2020 16:12:31 +0000
Message-ID: <85634.rc422514908@nixpkgs.nixlore.dev>
In-Reply-To: <85634.rc422437308@nixpkgs.nixlore.dev>
References: <85634@nixpkgs.nixlore.dev> <85634.rc422437308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85634#discussion_r422514908
X-GitHub-Login: Oro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/mindustry.nix b/nixos/modules/services/games/mindustry.nix
> @@ -0,0 +1,115 @@
> [...]
> +        type = types.attrs;
> +        default = { };
> +        example = {
> +          enableVotekick = true;
> +          socketInput = true;
> +        };
> +        description = ''
> +          Extra game configuration passed to mindustry-server via the config argument.

Agree, I have created an issue upstream at https://github.com/MindustryGame/wiki/issues/41. In the meantime I have appended the description string how to get available options.
