From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: add custom options
Date: Tue, 23 Oct 2018 13:53:13 +0000
Message-ID: <48875.rc227400990@nixpkgs.nixlore.dev>
In-Reply-To: <48875.patch.af8ae4939589@nixpkgs.nixlore.dev>
References: <48875@nixpkgs.nixlore.dev> <48875.patch.af8ae4939589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48875#discussion_r227400990
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -341,6 +341,44 @@ in
> [...]
> +      };
> +
> +      daemon = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = "
> +          Determines whether nginx should become a daemon. Mainly used
> +          during development.

`Mainly used during development` Can you elaborate on that?
