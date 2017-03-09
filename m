From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mpdscribble service
Date: Thu, 09 Mar 2017 15:03:13 +0000
Message-ID: <23660.rc105183430@nixpkgs.nixlore.dev>
In-Reply-To: <23660.rc105165190@nixpkgs.nixlore.dev>
References: <23660@nixpkgs.nixlore.dev> <23660.rc105165190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23660#discussion_r105183430
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mpdscribble.nix b/nixos/modules/services/misc/mpdscribble.nix
> @@ -0,0 +1,292 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.services.mpdscribble;
> +
> +  mkSection = cfg: optname: secname:

Not sure what you mean...
