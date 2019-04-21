From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Sun, 21 Apr 2019 13:00:34 +0000
Message-ID: <55422.rc277167329@nixpkgs.nixlore.dev>
In-Reply-To: <55422.rc277140675@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.rc277140675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r277167329
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ethminer.nix b/nixos/modules/services/misc/ethminer.nix
> @@ -0,0 +1,114 @@
> [...]
> +        type = types.int;
> +        default = -3333;
> +        description = "Ethminer api port. minus sign puts api in read-only mode.";
> +      };
> +
> +      wallet = mkOption {
> +        type = types.str;
> +        example = "1x0484A1EfB3C88B0C7dE21919D480fF51099c8113";

updated with the more example-like example (`0x0123456789abcdef0123456789abcdef01234567`)
