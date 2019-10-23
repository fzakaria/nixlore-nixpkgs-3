From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openarena: add module and test
Date: Wed, 23 Oct 2019 13:17:04 +0000
Message-ID: <71789.rc338040539@nixpkgs.nixlore.dev>
In-Reply-To: <71789.patch.230fc22e610a@nixpkgs.nixlore.dev>
References: <71789@nixpkgs.nixlore.dev> <71789.patch.230fc22e610a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71789#discussion_r338040539
X-GitHub-Login: dasJ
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

Why this abstraction?
