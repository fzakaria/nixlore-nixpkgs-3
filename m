From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headphones: init at 0.5.19
Date: Mon, 18 Feb 2019 02:53:32 +0000
Message-ID: <46514.rc257544754@nixpkgs.nixlore.dev>
In-Reply-To: <46514.patch.8d1ad4317c9a@nixpkgs.nixlore.dev>
References: <46514@nixpkgs.nixlore.dev> <46514.patch.8d1ad4317c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46514#discussion_r257544754
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/headphones.nix b/nixos/modules/services/misc/headphones.nix
> @@ -0,0 +1,87 @@
> [...]
> +      };
> +      host = mkOption {
> +        type = types.str;
> +        default = "localhost";
> +        description = "Host to listen on.";
> +      };
> +      port = mkOption {
> +        type = types.ints.u16;

Btw, there's `types.port` for the future
