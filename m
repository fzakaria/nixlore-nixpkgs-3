From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpl: init at 1.5.6
Date: Thu, 28 Sep 2017 12:47:20 +0000
Message-ID: <29894.rc141606788@nixpkgs.nixlore.dev>
In-Reply-To: <29894.rc141584701@nixpkgs.nixlore.dev>
References: <29894@nixpkgs.nixlore.dev> <29894.rc141584701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29894#discussion_r141606788
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/rpl/default.nix b/pkgs/tools/text/rpl/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  # Tests not included in pip package.
> +  doCheck = false;
> +
> +  src = fetchFromGitHub {
> +    owner="kcoyner";
> +    repo="rpl";
> +    rev="v${version}";

I've aligned = with vim-lion, hopes that's not a problem xD
