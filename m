From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Mon, 21 Oct 2019 10:38:38 +0000
Message-ID: <60788.rc336947714@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc336921583@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc336921583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r336947714
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -0,0 +1,463 @@
> [...]
> +        type = lib.types.attrs;
> +        default = {};
> +        description = ''
> +          Extra environment variables to pass to all mastodon services
> +        '';
> +      };
> +
> +      automaticMigrations = lib.mkOption {

It's not like it's complicated to add, so why not
