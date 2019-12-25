From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ethminer: 0.18.0-rc.0 -> 0.18.0
Date: Wed, 25 Dec 2019 15:45:37 +0000
Message-ID: <75400.rc361323185@nixpkgs.nixlore.dev>
In-Reply-To: <75400.rc361230418@nixpkgs.nixlore.dev>
References: <75400@nixpkgs.nixlore.dev> <75400.rc361230418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75400#discussion_r361323185
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ethminer.nix b/nixos/modules/services/misc/ethminer.nix
> @@ -71,7 +71,7 @@ in
>  
>        maxPower = mkOption {
>          type = types.int;
> -        default = 115;
> +        default = 113;

yes, it would only matter if lots of people started mining with this package/module. it may just be me at the moment :)
