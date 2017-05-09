From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard: 0.0.20170421 -> 0.0.20170517
Date: Tue, 09 May 2017 15:46:27 +0000
Message-ID: <25646.rc115525654@nixpkgs.nixlore.dev>
In-Reply-To: <25646.rc115515506@nixpkgs.nixlore.dev>
References: <25646@nixpkgs.nixlore.dev> <25646.rc115515506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25646#discussion_r115525654
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -137,12 +137,12 @@ let
>    generateConf = name: values: pkgs.writeText "wireguard-${name}.conf" ''

Maybe, maybe not. Can you bring that up as a separate pull request in a separate issue? This one is about the upcoming version bump and preshared-key changes, not about some initiative to rewrite the whole module.
