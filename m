From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feature/xonotic module
Date: Mon, 30 Mar 2020 17:54:21 +0000
Message-ID: <83761.rc400383460@nixpkgs.nixlore.dev>
In-Reply-To: <83761.patch.20bd4749630e@nixpkgs.nixlore.dev>
References: <83761@nixpkgs.nixlore.dev> <83761.patch.20bd4749630e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83761#discussion_r400383460
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/xonotic.nix b/nixos/modules/services/games/xonotic.nix
> @@ -0,0 +1,88 @@
> [...]
> +  options = {
> +    services.xonotic = {
> +      enable = mkEnableOption "Xonotic servers";
> +
> +      servers = mkOption {
> +        type = types.loaOf serverModule;
> +        default = {};
> +        description = "available serves";

typo?
