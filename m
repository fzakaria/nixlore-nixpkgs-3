From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ultimate-oldschool-pc-font-pack: init at 1.0
Date: Tue, 25 Sep 2018 11:29:22 +0000
Message-ID: <45969.rc220154282@nixpkgs.nixlore.dev>
In-Reply-To: <45969.patch.1def63c923fb@nixpkgs.nixlore.dev>
References: <45969@nixpkgs.nixlore.dev> <45969.patch.1def63c923fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45969#discussion_r220154282
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/ultimate-oldschool-pc-font-pack/default.nix b/pkgs/data/fonts/ultimate-oldschool-pc-font-pack/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "7666cf23176e34ea03a218b5c1500f4ad729d97150ab7bdb7cf2adf4c99a9a7a";
> +  };
> +
> +  buildInputs = [ unzip ];
> +
> +  dontBuild = true;
> +
> +  sourceRoot = ".";

Resolved in #47313
