From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: init at 0.2
Date: Sat, 28 Dec 2019 09:09:45 +0000
Message-ID: <76185.rc361785512@nixpkgs.nixlore.dev>
In-Reply-To: <76185.rc361369498@nixpkgs.nixlore.dev>
References: <76185@nixpkgs.nixlore.dev> <76185.rc361369498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76185#discussion_r361785512
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/xow.nix b/nixos/modules/services/hardware/xow.nix
> @@ -0,0 +1,31 @@
> +{ config, pkgs, lib, ... }:
> +
> +let
> +  cfg = config.services.hardware.xow;
> +in {
> +  options.services.hardware.xow = {
> +    enable = lib.mkOption {

Didn't know about that, thanks!
