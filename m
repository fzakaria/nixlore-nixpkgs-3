From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ultimate-oldschool-pc-font-pack: init at 1.0
Date: Mon, 24 Sep 2018 06:44:46 +0000
Message-ID: <45969.rc219738971@nixpkgs.nixlore.dev>
In-Reply-To: <45969.patch.1def63c923fb@nixpkgs.nixlore.dev>
References: <45969@nixpkgs.nixlore.dev> <45969.patch.1def63c923fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45969#discussion_r219738971
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/ultimate-oldschool-pc-font-pack/default.nix b/pkgs/data/fonts/ultimate-oldschool-pc-font-pack/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  dontBuild = true;
> +
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +    mkdir -p $out/share/fonts/truetype
> +    pwd

Left over from debugging?
