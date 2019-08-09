From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adwaita-qt: 1.0 -> 1.1.0
Date: Fri, 09 Aug 2019 14:07:57 +0000
Message-ID: <65913.rc312495650@nixpkgs.nixlore.dev>
In-Reply-To: <65913.rc312321325@nixpkgs.nixlore.dev>
References: <65913@nixpkgs.nixlore.dev> <65913.rc312321325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65913#discussion_r312495650
X-GitHub-Login: worldofpeace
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

But then it would mirror the kinda messy hierarchy we have for packages.
Maybe it doesn't have to be namespaced?
