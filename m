From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adwaita-qt: 1.0 -> 1.1.0
Date: Fri, 09 Aug 2019 14:25:00 +0000
Message-ID: <65913.rc312503770@nixpkgs.nixlore.dev>
In-Reply-To: <65913.rc312321325@nixpkgs.nixlore.dev>
References: <65913@nixpkgs.nixlore.dev> <65913.rc312321325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65913#discussion_r312503770
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/adwaita-qt.nix b/nixos/modules/config/adwaita-qt.nix
> @@ -0,0 +1,30 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;
> +{
> +  options = {
> +    adwaita-qt.enable = mkOption {

Well with something like `misc` at least the mess won't be interleaved with the structured parts.

Maybe `theming.adwaita-qt.enable`?
