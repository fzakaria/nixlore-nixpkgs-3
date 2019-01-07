From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP]: add fastd module
Date: Mon, 07 Jan 2019 21:37:17 +0000
Message-ID: <53481.rc245806366@nixpkgs.nixlore.dev>
In-Reply-To: <53481.patch.714a13e743ec@nixpkgs.nixlore.dev>
References: <53481@nixpkgs.nixlore.dev> <53481.patch.714a13e743ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53481#discussion_r245806366
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fastd.nix b/nixos/modules/services/networking/fastd.nix
> @@ -0,0 +1,374 @@
> [...]
> +        type = types.bool;
> +        description = ''
> +          Hides sensitive data in logs.
> +        '';
> +      };
> +
> +      package = mkOption {
> +        default = pkgs.fastd;

example = literalExample "pkgs.fastd";
