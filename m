From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guacamole: init at 0.9.14
Date: Fri, 12 Oct 2018 11:41:33 +0000
Message-ID: <48140.rc224756414@nixpkgs.nixlore.dev>
In-Reply-To: <48140.rc224704193@nixpkgs.nixlore.dev>
References: <48140@nixpkgs.nixlore.dev> <48140.rc224704193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48140#discussion_r224756414
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/guacamole.nix b/nixos/modules/services/web-apps/guacamole.nix
> @@ -0,0 +1,138 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.services.guacamole;
> +  uid = 54201;
> +  gid = 54201;

Indeed, should do.
