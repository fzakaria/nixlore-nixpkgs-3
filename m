From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/caddy: add support for Caddy v2
Date: Fri, 08 May 2020 17:32:24 +0000
Message-ID: <86686.rc422272771@nixpkgs.nixlore.dev>
In-Reply-To: <86686.rc422108257@nixpkgs.nixlore.dev>
References: <86686@nixpkgs.nixlore.dev> <86686.rc422108257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86686#discussion_r422272771
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy.nix b/nixos/modules/services/web-servers/caddy.nix
> @@ -50,28 +79,37 @@ in {
> [...]
> +        See https://caddyserver.com/docs/conventions#file-locations.
>        '';
>      };
>  
>      package = mkOption {
> -      default = pkgs.caddy;
> -      defaultText = "pkgs.caddy";
> +      default = pkgs.caddy2;

@xfix So just failing the build is good enough? Okay, thanks!
