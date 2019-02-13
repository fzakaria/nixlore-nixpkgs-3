From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Wed, 13 Feb 2019 13:45:49 +0000
Message-ID: <55422.rc256400555@nixpkgs.nixlore.dev>
In-Reply-To: <55422.rc255311871@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.rc255311871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r256400555
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ethminer.nix b/nixos/modules/services/misc/ethminer.nix
> @@ -0,0 +1,96 @@
> [...]
> +        type = types.string;
> +        default = "ethereum-wallet-address-here";
> +        description = "ethereum waller address";
> +      };
> +
> +      pool = mkOption {
> +        type = types.string;
> +        default = "mining pool address";

updated to valid defaults
