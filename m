From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add config.services.xserver.windowManager.sway
Date: Fri, 02 Dec 2016 20:53:13 +0000
Message-ID: <19663.rc90717630@nixpkgs.nixlore.dev>
In-Reply-To: <19663.rc89950669@nixpkgs.nixlore.dev>
References: <19663@nixpkgs.nixlore.dev> <19663.rc89950669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19663#discussion_r90717630
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/sway.nix b/nixos/modules/services/x11/window-managers/sway.nix
> @@ -0,0 +1,63 @@
> [...]
> +    environment.systemPackages = [ pkg ];
> +  };
> +
> +in
> +
> +{
> +  options.services.xserver.windowManager = {
> +    sway = swayOption "sway";

this is based on i3.nix, sure it does not need the function or mkMerge anymore, could be simplified..
