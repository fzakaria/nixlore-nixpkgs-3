From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Fri, 23 Nov 2018 20:06:39 +0000
Message-ID: <50618.rc236013775@nixpkgs.nixlore.dev>
In-Reply-To: <50618.rc234468365@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev> <50618.rc234468365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#discussion_r236013775
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -336,6 +336,7 @@
>        solr = 309;
>        alerta = 310;
>        minetest = 311;
> +      bitcoin = 333;

This is the user id, has nothing to do with ports.
