From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Wed, 01 May 2019 10:28:56 +0000
Message-ID: <50618.rc280042083@nixpkgs.nixlore.dev>
In-Reply-To: <50618.rc234468365@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev> <50618.rc234468365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#discussion_r280042083
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -336,6 +336,7 @@
>        solr = 309;
>        alerta = 310;
>        minetest = 311;
> +      bitcoin = 333;

Shouldn't bitcoind work without static UID/GID and systemd Dynamic User ?
