From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/factorio: add extraSettings and package options
Date: Mon, 21 Sep 2020 17:57:37 +0000
Message-ID: <77478.rc492245740@nixpkgs.nixlore.dev>
In-Reply-To: <77478.rc365500051@nixpkgs.nixlore.dev>
References: <77478@nixpkgs.nixlore.dev> <77478.rc365500051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77478#discussion_r492245740
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
> @@ -37,7 +36,7 @@ let
>      only_admins_can_pause_the_game = true;
>      autosave_only_on_server = true;
>      admins = [];
> -  };
> +  } // cfg.extraSettings;

that being said, do you mind making an issue on github? better way to track than a comment, and please cc me
