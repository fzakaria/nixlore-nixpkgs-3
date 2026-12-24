From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cleanuparr: init
Date: Thu, 24 Dec 2026 06:42:17 +0000
Message-ID: <593588.rc5043123290@nixpkgs.nixlore.dev>
In-Reply-To: <593588.rc5003201035@nixpkgs.nixlore.dev>
References: <593588@nixpkgs.nixlore.dev> <593588.rc5003201035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593588#discussion_r5043123290
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/cleanuparr.nix b/nixos/modules/services/misc/cleanuparr.nix
> @@ -0,0 +1,293 @@
> [...]
> +            default = "cleanuparr";
> +            description = "PostgreSQL database name.";
> +          };
> +
> +          POSTGRES_EXTRA_PARAMS = lib.mkOption {
> +            type = lib.types.nullOr lib.types.str;
> +            default = null;
> +            example = "SSL Mode=Require;Trust Server Certificate=true";

yes, it is intentional :) 
added a link to where I got the parameters from
