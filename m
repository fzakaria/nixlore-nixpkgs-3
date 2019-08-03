From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] click: 0.3.2 -> 0.4.2
Date: Sat, 03 Aug 2019 18:45:46 +0000
Message-ID: <65857.rc310359919@nixpkgs.nixlore.dev>
In-Reply-To: <65857.patch.c5f622bec9f7@nixpkgs.nixlore.dev>
References: <65857@nixpkgs.nixlore.dev> <65857.patch.c5f622bec9f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65857#discussion_r310359919
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/click/default.nix b/pkgs/applications/networking/cluster/click/default.nix
> @@ -4,18 +4,16 @@ with rustPlatform;
> [...]
>      repo = "click";
> -    sha256 = "0sbj41kypn637z1w115w2h5v6bxz3y6w5ikgpx3ihsh89lkc19d2";
> +    sha256 = "18mpzvvww2g6y2d3m8wcfajzdshagihn59k03xvcknd5d8zxagl3";
>    };
>  
> -  cargoSha256 = "1179a17lfr3001vp1a2adbkhdm9677n56af2c0zvkr18jas6b2w7";
> -
> -  patches = [ ./fix_cargo_lock_version.patch ];

You need to delete the patch in the nixpkgs tree.
