From: "pcarrier" <pcarrier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/services/hardware/u2f: init
Date: Sun, 26 Nov 2017 10:56:24 +0000
Message-ID: <32069.rc153066341@nixpkgs.nixlore.dev>
In-Reply-To: <32069.rc153066133@nixpkgs.nixlore.dev>
References: <32069@nixpkgs.nixlore.dev> <32069.rc153066133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32069#discussion_r153066341
X-GitHub-Login: pcarrier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/u2f.nix b/nixos/modules/services/hardware/u2f.nix
> @@ -0,0 +1,31 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +let
> +  cfg = config.services.u2f;
> +in {
> +  options = {
> +    services.u2f = {

Good idea thanks
