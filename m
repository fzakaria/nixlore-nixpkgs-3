From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sweet: init at 1.10.5
Date: Wed, 11 Dec 2019 03:22:54 +0000
Message-ID: <74966.rc356387267@nixpkgs.nixlore.dev>
In-Reply-To: <74966.patch.4c8ffa4e8f25@nixpkgs.nixlore.dev>
References: <74966@nixpkgs.nixlore.dev> <74966.patch.4c8ffa4e8f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74966#discussion_r356387267
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/sweet/default.nix b/pkgs/data/themes/sweet/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    (fetchurl {
> +      url    = "https://github.com/EliverLara/Sweet/releases/download/v${version}/Sweet-mars.zip";
> +      sha256 = "0n2dkl35qrik10wvhvkayyra987p03g56pxhz5kc73cbsl5zd96l";
> +    })
> +    (fetchurl {
> +      url    = "https://github.com/EliverLara/Sweet/releases/download/v${version}/Sweet.zip";
> +      sha256 = "0wwmc3wj2pjg4kimfkvcsimk3s4s7l7k000vxqi8yjlfs70f273c";
> +    })

Please don't vertical align `=`. It's not a style used in nixpkgs (or rather, should).
