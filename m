From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various window managers
Date: Fri, 15 May 2020 01:17:52 +0000
Message-ID: <87716.rc425514138@nixpkgs.nixlore.dev>
In-Reply-To: <87716.rc424400106@nixpkgs.nixlore.dev>
References: <87716@nixpkgs.nixlore.dev> <87716.rc424400106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87716#discussion_r425514138
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/lwm.nix b/nixos/modules/services/x11/window-managers/lwm.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +let
> +  cfg = config.services.xserver.windowManager.lwm;
> +in
> +{
> +  ###### interface
> +  options = {
> +    services.xserver.windowManager.lwm.enable = mkEnableOption "lwm";

I will do it in a "treewide" fashion.
