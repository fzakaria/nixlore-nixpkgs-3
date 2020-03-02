From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polybar: init
Date: Mon, 02 Mar 2020 12:23:34 +0000
Message-ID: <81510.rc386361667@nixpkgs.nixlore.dev>
In-Reply-To: <81510.rc386358385@nixpkgs.nixlore.dev>
References: <81510@nixpkgs.nixlore.dev> <81510.rc386358385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81510#discussion_r386361667
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/polybar.nix b/nixos/modules/programs/polybar.nix
> @@ -0,0 +1,41 @@
> +{ config, lib, pkgs, ... }:
> +
> +{
> +  options.programs.polybar = with lib; {
> +
> +    enable = mkOption {

Yes, but I wanted to use the `relatedPackages` attribute as the other programs do.
