From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fusion inventory: Init at 2.3.18
Date: Wed, 23 Aug 2017 19:27:32 +0000
Message-ID: <28503.rc134847902@nixpkgs.nixlore.dev>
In-Reply-To: <28503.patch.1a23ff8a13e4@nixpkgs.nixlore.dev>
References: <28503@nixpkgs.nixlore.dev> <28503.patch.1a23ff8a13e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28503#discussion_r134847902
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/fusion-inventory.nix b/nixos/modules/services/monitoring/fusion-inventory.nix
> @@ -0,0 +1,71 @@
> [...]
> +        default = false;
> +        description = ''
> +          Whether to run the Fusion Inventory agent on this machine.
> +        '';
> +      };
> +
> +      servers = mkOption {
> +        type = types.listOf types.string;

Please use `types.str`
