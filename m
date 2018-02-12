From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] morty: init -> 0.2.0
Date: Mon, 12 Feb 2018 13:40:06 +0000
Message-ID: <34886.rc167557686@nixpkgs.nixlore.dev>
In-Reply-To: <34886.patch.e9ff80d24a14@nixpkgs.nixlore.dev>
References: <34886@nixpkgs.nixlore.dev> <34886.patch.e9ff80d24a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34886#discussion_r167557686
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/morty.nix b/nixos/tests/morty.nix
> @@ -0,0 +1,33 @@
> [...]
> +    { mortyProxyWithKey =
> +
> +      { config, pkgs, ... }:
> +      { services.morty = {
> +          enable = true;
> +	  key = "78a9cd0cfee20c672f78427efb2a2a96036027f0";
> +	  port = 3001;
> +	};

Please unindent `enable` by 2 spaces, then indent the rest to be in line with the enable line.
