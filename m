From: "sterfield" <sterfield@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Sickbeard/Sickgear/Sickrage: Init and module
Date: Sat, 15 Sep 2018 18:12:28 +0000
Message-ID: <46607.rc217891747@nixpkgs.nixlore.dev>
In-Reply-To: <46607.r155721084@nixpkgs.nixlore.dev>
References: <46607@nixpkgs.nixlore.dev> <46607.r155721084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46607#discussion_r217891747
X-GitHub-Login: sterfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sickbeard.nix b/nixos/modules/services/networking/sickbeard.nix
> @@ -0,0 +1,92 @@
> +{ config, lib, pkgs, ... }:

I don't think the nixos module belongs here. Sonarr, couchpotato modules are stored under `nixos/modules/services/misc` so I think sickbeard should be put there as well.
