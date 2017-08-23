From: "mpcsh" <mpcsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: improve documentation
Date: Wed, 23 Aug 2017 20:10:06 +0000
Message-ID: <28481.rc134857332@nixpkgs.nixlore.dev>
In-Reply-To: <28481.rc134781816@nixpkgs.nixlore.dev>
References: <28481@nixpkgs.nixlore.dev> <28481.rc134781816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28481#discussion_r134857332
X-GitHub-Login: mpcsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy.nix b/nixos/modules/services/web-servers/caddy.nix
> @@ -6,90 +6,101 @@ let
>    cfg = config.services.caddy;
>    configFile = pkgs.writeText "Caddyfile" cfg.config;
>  in
> -{
> -  options.services.caddy = {
> -    enable = mkEnableOption "Caddy web server";
> +  {

Ah, I didn't catch that. Thank you. Should've looked more carefully. Fixed now, squashed with the original commit.
