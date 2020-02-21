From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-store-gcs-proxy service
Date: Fri, 21 Feb 2020 12:37:14 +0000
Message-ID: <79925.rc382558994@nixpkgs.nixlore.dev>
In-Reply-To: <79925.rc382028483@nixpkgs.nixlore.dev>
References: <79925@nixpkgs.nixlore.dev> <79925.rc382028483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79925#discussion_r382558994
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nix-store-gcs-proxy.nix b/nixos/modules/services/networking/nix-store-gcs-proxy.nix
> @@ -0,0 +1,74 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  opts = { name, config, ... }: {
> +    options = {
> +      enable = mkOption {

fair
