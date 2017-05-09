From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard: 0.0.20170421 -> 0.0.20170517
Date: Tue, 09 May 2017 15:10:46 +0000
Message-ID: <25646.rc115515506@nixpkgs.nixlore.dev>
In-Reply-To: <25646.patch.6e50243d9894@nixpkgs.nixlore.dev>
References: <25646@nixpkgs.nixlore.dev> <25646.patch.6e50243d9894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25646#discussion_r115515506
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -137,12 +137,12 @@ let
>    generateConf = name: values: pkgs.writeText "wireguard-${name}.conf" ''

This module should be probably rewritten **later** to use wg-quick, since it lakes of features like auto-mtu and the default gateway over wireguard trick.
