From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Fri, 08 Nov 2019 14:25:04 +0000
Message-ID: <66978.rc344196744@nixpkgs.nixlore.dev>
In-Reply-To: <66978.rc344012655@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev> <66978.rc344012655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#discussion_r344196744
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-image.nix b/nixos/modules/virtualisation/digital-ocean-image.nix
> @@ -0,0 +1,69 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +let
> +  cfg = config.virtualisation.digitalOceanImage;

@arianvp thank you! Yes, I think I have misunderstanding about the use of `cfg = config.virtualisation.digitalOceanImage` here.
