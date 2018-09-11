From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.block-io: init at 1.1.8
Date: Tue, 11 Sep 2018 12:36:20 +0000
Message-ID: <42619.rc216651707@nixpkgs.nixlore.dev>
In-Reply-To: <42619.patch.71a8aafbb8a2@nixpkgs.nixlore.dev>
References: <42619@nixpkgs.nixlore.dev> <42619.patch.71a8aafbb8a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42619#discussion_r216651707
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/block-io/default.nix b/pkgs/development/python-modules/block-io/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  # Tests needs a BlockIO API key to run properly
> +  # https://github.com/BlockIo/block_io-python/blob/79006bc8974544b70a2d8e9f19c759941d32648e/test.py#L18
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "The easiest way to integrate Bitcoin, Dogecoin and Litecoin in your applications. Sign up at Block.io for your API key.";

https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
