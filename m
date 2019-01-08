From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Tue, 08 Jan 2019 03:34:43 +0000
Message-ID: <53416.rc245869101@nixpkgs.nixlore.dev>
In-Reply-To: <53416.r190079649@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.r190079649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r245869101
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale/funkwhale.nix
> @@ -0,0 +1,329 @@
> [...]
> +        description = ''
> +          Update it to match the domain that will be used to reach your funkwhale instance
> +        '';
> +      };
> +
> +      django_secret_key = mkOption {
> +        type = types.str;
> +        default = "";

Shouldn't be a default.
