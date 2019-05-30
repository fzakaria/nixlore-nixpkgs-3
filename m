From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Barco clickshare
Date: Thu, 30 May 2019 17:02:45 +0000
Message-ID: <59891.rc289080475@nixpkgs.nixlore.dev>
In-Reply-To: <59891.patch.b38bdf6d2fad@nixpkgs.nixlore.dev>
References: <59891@nixpkgs.nixlore.dev> <59891.patch.b38bdf6d2fad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59891#discussion_r289080475
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/clickshare.nix b/nixos/modules/programs/clickshare.nix
> @@ -0,0 +1,16 @@
> +{ config, lib, pkgs, ... }:
> +
> +{
> +
> +  options.programs.clickshare-csc1.enable =
> +    lib.options.mkEnableOption "Barco ClickShare CSC-1 driver/client";

Probably we should add a line that users need to be added to the `clickshare` group to be able to use it.
