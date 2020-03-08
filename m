From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanod | nixos/nanod: init at 20.0
Date: Sun, 08 Mar 2020 13:00:24 +0000
Message-ID: <80161.rc389367271@nixpkgs.nixlore.dev>
In-Reply-To: <80161.patch.b34ba2f33abd@nixpkgs.nixlore.dev>
References: <80161@nixpkgs.nixlore.dev> <80161.patch.b34ba2f33abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80161#discussion_r389367271
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nanod.nix b/nixos/modules/services/networking/nanod.nix
> @@ -0,0 +1,106 @@
> [...]
> +          address = "::1";
> +          enable = true;
> +          port = 7078;
> +        };
> +      };
> +    };
> +
> +    rpcConfig = mkOption {

Might be more clear to name as: `rpcConfig` -> `rpcConfigFile` and `rpcConfigOptions` -> `rpcConfig`... but just my opinion, take it or leave it :man_shrugging:
