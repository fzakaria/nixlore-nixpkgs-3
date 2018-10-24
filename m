From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.sway-beta: module init (temporary until sway-beta becomes sway-1.0)
Date: Wed, 24 Oct 2018 21:56:42 +0000
Message-ID: <48916.rc227974393@nixpkgs.nixlore.dev>
In-Reply-To: <48916.rc227969506@nixpkgs.nixlore.dev>
References: <48916@nixpkgs.nixlore.dev> <48916.rc227969506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48916#discussion_r227974393
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway-beta.nix b/nixos/modules/programs/sway-beta.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +let
> +  cfg = config.programs.sway-beta;
> +  swayPackage = cfg.package;
> +in {
> +  options.programs.sway-beta = {
> +    enable = mkEnableOption ''
> +      Sway, the i3-compatible tiling Wayland compositor. This module will be removed after the final release of Sway 1.0"

good eye, fixed. thanks.
