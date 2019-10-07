From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] criterion: init at version 2.3.3
Date: Mon, 07 Oct 2019 13:13:06 +0000
Message-ID: <70609.rc332009745@nixpkgs.nixlore.dev>
In-Reply-To: <70609.rc332006969@nixpkgs.nixlore.dev>
References: <70609@nixpkgs.nixlore.dev> <70609.rc332006969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70609#discussion_r332009745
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

Seeing as `pkg-config` goes undetected the same way, I don't think it's a `boxfort` problem.
