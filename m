From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nginx: add gitweb sub-service
Date: Thu, 29 Mar 2018 13:47:08 +0000
Message-ID: <37921.rc178060668@nixpkgs.nixlore.dev>
In-Reply-To: <37921.rc177965744@nixpkgs.nixlore.dev>
References: <37921@nixpkgs.nixlore.dev> <37921.rc177965744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37921#discussion_r178060668
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/gitweb.nix b/nixos/modules/services/web-servers/nginx/gitweb.nix
> @@ -0,0 +1,91 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.services.nginx.gitweb;
> +  gitwebConfigFile = pkgs.writeText "gitweb.conf" ''

@wmertens Done, thanks!
