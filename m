From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Mon, 09 Sep 2019 13:43:33 +0000
Message-ID: <68327.rc322249250@nixpkgs.nixlore.dev>
In-Reply-To: <68327.rc322073949@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev> <68327.rc322073949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#discussion_r322249250
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moin.nix b/nixos/modules/services/web-apps/moin.nix
> @@ -0,0 +1,273 @@
> +{ config, lib, pkgs, ... }:
> +with lib;
> +
> +let
> +  cfg = config.services.moin;
> +  pkg = pkgs.python27Packages.moinmoin;
> +  dataDir = "/var/lib/moin";

@mmilata ah sorry. I just gave the module a quick look over and missed that fact. :+1:
