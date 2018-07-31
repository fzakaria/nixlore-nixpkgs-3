From: "borisbabic" <borisbabic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitAndTools.pre-commit: init at 1.10.4
Date: Tue, 31 Jul 2018 08:33:55 +0000
Message-ID: <44239.rc206439650@nixpkgs.nixlore.dev>
In-Reply-To: <44239.rc206399331@nixpkgs.nixlore.dev>
References: <44239@nixpkgs.nixlore.dev> <44239.rc206399331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44239#discussion_r206439650
X-GitHub-Login: borisbabic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pre-commit/default.nix b/pkgs/development/tools/pre-commit/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    identify
> +    nodeenv
> +    six
> +    toml
> +    virtualenv
> +  ];
> +
> +  doCheck = false;

The tests fail on python3 due to a windll dependency. I will add a comment explaining, I should have done that right away :sweat_smile:
