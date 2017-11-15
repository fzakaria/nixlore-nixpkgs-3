From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql module: fix flaky check
Date: Wed, 15 Nov 2017 22:03:51 +0000
Message-ID: <31641.rc151265562@nixpkgs.nixlore.dev>
In-Reply-To: <31641.patch.9f7315caf2dd@nixpkgs.nixlore.dev>
References: <31641@nixpkgs.nixlore.dev> <31641.patch.9f7315caf2dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31641#discussion_r151265562
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -7,6 +7,11 @@ let
>    cfg = config.services.mysql;
>  
>    mysql = cfg.package;
> +  
> +  isMariaDB =

Very well expressed, better than what I could have come up with. 👍
