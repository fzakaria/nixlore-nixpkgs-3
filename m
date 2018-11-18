From: "dongcarl" <dongcarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Sun, 18 Nov 2018 23:52:42 +0000
Message-ID: <50618.rc234469038@nixpkgs.nixlore.dev>
In-Reply-To: <50618.rc234468365@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev> <50618.rc234468365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#discussion_r234469038
X-GitHub-Login: dongcarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -336,6 +336,7 @@
>        solr = 309;
>        alerta = 310;
>        minetest = 311;
> +      bitcoin = 333;

@jb55 Because `bitcoind` default ports all end with 333, and 333 was below the cap of 399
