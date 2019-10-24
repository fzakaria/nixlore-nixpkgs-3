From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openarena: add module and test
Date: Thu, 24 Oct 2019 10:38:56 +0000
Message-ID: <71789.rc338502419@nixpkgs.nixlore.dev>
In-Reply-To: <71789.rc338040539@nixpkgs.nixlore.dev>
References: <71789@nixpkgs.nixlore.dev> <71789.rc338040539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71789#discussion_r338502419
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/openarena.nix b/nixos/modules/services/games/openarena.nix
> @@ -0,0 +1,61 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  name = "OpenArena";

Over-eager variable extraction? I've inlined this variable now.
