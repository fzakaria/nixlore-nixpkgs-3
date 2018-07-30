From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitAndTools.pre-commit: init at 1.10.4
Date: Mon, 30 Jul 2018 22:43:44 +0000
Message-ID: <44239.rc206345779@nixpkgs.nixlore.dev>
In-Reply-To: <44239@nixpkgs.nixlore.dev>
References: <44239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44239#discussion_r206345779
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pre-commit/default.nix b/pkgs/development/tools/pre-commit/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    virtualenv
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A framework for managing and maintaining multi-language pre-commit hooks.";
> +    homepage = https://pre-commit.com/;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ borisbabic ];

You need to add yourself to https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix. Please do so in an additional commit.
