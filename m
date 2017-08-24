From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: improve documentation
Date: Thu, 24 Aug 2017 06:49:48 +0000
Message-ID: <28481.rc134938487@nixpkgs.nixlore.dev>
In-Reply-To: <28481.patch.8511a3378b3a@nixpkgs.nixlore.dev>
References: <28481@nixpkgs.nixlore.dev> <28481.patch.8511a3378b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28481#discussion_r134938487
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy.nix b/nixos/modules/services/web-servers/caddy.nix
> @@ -37,9 +47,9 @@ in
> [...]
>        description = ''
> -        The data directory, for storing certificates. Before 17.09, this
> -        would create a .caddy directory. With 17.09 the contents of the
> -        .caddy directory are in the specified data directory instead.
> +          The data directory, for storing certificates. Before 17.09, this
> +          would create a .caddy directory. With 17.09 the contents of the
> +          .caddy directory are in the specified data directory instead.
>        '';

indentation is wrong here - should be 2, not 4.
