From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] staytus, staytus-module: init at 2017-11-08
Date: Tue, 14 Nov 2017 16:00:48 +0000
Message-ID: <31475.rc150877303@nixpkgs.nixlore.dev>
In-Reply-To: <31475.patch.d8d306ce08a8@nixpkgs.nixlore.dev>
References: <31475@nixpkgs.nixlore.dev> <31475.patch.d8d306ce08a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31475#discussion_r150877303
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/staytus.nix b/nixos/modules/services/monitoring/staytus.nix
> @@ -0,0 +1,370 @@
> [...]
> +        description = "The theme to activate";
> +      };
> +
> +      #databaseType = mkOption {
> +      #  type = types.str;
> +      #  default = "postgresql";
> +      #  description = "Type of database";
> +      #};

Can your remove this?
