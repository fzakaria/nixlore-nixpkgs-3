From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: add service
Date: Thu, 27 Dec 2018 18:21:46 +0000
Message-ID: <52638.rc244202545@nixpkgs.nixlore.dev>
In-Reply-To: <52638.patch.c29854b49dbd@nixpkgs.nixlore.dev>
References: <52638@nixpkgs.nixlore.dev> <52638.patch.c29854b49dbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52638#discussion_r244202545
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -0,0 +1,113 @@
> [...]
> +        defaultText = "pkgs.miniflux";
> +        description = "Which miniflux package to use.";
> +      };
> +
> +      user = mkOption {
> +        type = types.str;
> +        default = "miniflux";
> +        example = "miniflux";

No need to add an example when it's the default anyways (the default will displayed be in the docs too), same for some of the other options.
