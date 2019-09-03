From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/modules/services/x11/hardware/: add cmt module
Date: Tue, 03 Sep 2019 17:05:08 +0000
Message-ID: <67241.rc320380537@nixpkgs.nixlore.dev>
In-Reply-To: <67241.patch.fa538528043e@nixpkgs.nixlore.dev>
References: <67241@nixpkgs.nixlore.dev> <67241.patch.fa538528043e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67241#discussion_r320380537
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/hardware/cmt.nix b/nixos/modules/services/x11/hardware/cmt.nix
> @@ -0,0 +1,52 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = "Enable chrome multitouch input (cmt). Touchpad drivers that are configured for chromebooks.";
> +      };
> +      models = mkOption {
> +        type = types.enum [ "atlas" "banjo" "candy" "caroline" "cave" "celes" "clapper" "cyan" "daisy" "elan" "elm" "enguarde" "eve" "expresso" "falco" "gandof" "glimmer" "gnawty" "heli" "kevin" "kip" "leon" "lulu" "orco" "pbody" "peppy" "pi" "pit" "puppy" "quawks" "rambi" "samus" "snappy" "spring" "squawks" "swanky" "winky" "wolf" "auron_paine" "auron_yuna" "daisy_skate" "nyan_big" "nyan_blaze" "veyron_jaq" "veyron_jerry" "veyron_mighty" "veyron_minnie" "veyron_speedy" ];
> +        default = [];
> +        example = [ "banjo" ];

Not a valid example either, the type doesn't represent a list
