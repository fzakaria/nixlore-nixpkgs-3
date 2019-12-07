From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mame: 0.215 -> 0.216
Date: Sat, 07 Dec 2019 19:03:27 +0000
Message-ID: <74722.rc355138090@nixpkgs.nixlore.dev>
In-Reply-To: <74722@nixpkgs.nixlore.dev>
References: <74722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74722#discussion_r355138090
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mame.nix b/nixos/modules/programs/mame.nix
> @@ -0,0 +1,51 @@
> +{ config, lib, pkgs, ... }:

this seems to be more a service than program specific settings
