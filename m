From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Mon, 09 Sep 2019 13:06:08 +0000
Message-ID: <68327.rc322230776@nixpkgs.nixlore.dev>
In-Reply-To: <68327.rc322083705@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev> <68327.rc322083705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#discussion_r322230776
X-GitHub-Login: mmilata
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

I honestly don't know which name is preferred. The project seems to use "MoinMoin" the most, however not lowercase "moinmoin". They also use "moin" for source archive, github repo, CLI etc so I went with that. Happy to change it if matching the package name is more important.
