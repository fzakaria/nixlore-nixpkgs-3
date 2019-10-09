From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] criterion: init at version 2.3.3
Date: Wed, 09 Oct 2019 11:17:07 +0000
Message-ID: <70609.rc332957400@nixpkgs.nixlore.dev>
In-Reply-To: <70609.rc332006969@nixpkgs.nixlore.dev>
References: <70609@nixpkgs.nixlore.dev> <70609.rc332006969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70609#discussion_r332957400
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      pkg-config
> +      boxfort
> +      libcsptr
> +      dyncall
> +      nanomsg
> +    ];
> +
> +  # CMake needs a little help to find BoxFort and pkg-config

I suspect their modification of `$LD_LIBRARY_PATH` fixed it on their side, I tested it locally and it works
