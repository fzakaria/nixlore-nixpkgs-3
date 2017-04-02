From: "MDeltaX" <MDeltaX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add services for Bitcoin, Dash, Parity and Monero
Date: Sun, 02 Apr 2017 22:29:16 +0000
Message-ID: <24576.rc109322111@nixpkgs.nixlore.dev>
In-Reply-To: <24576.rc109321385@nixpkgs.nixlore.dev>
References: <24576@nixpkgs.nixlore.dev> <24576.rc109321385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24576#discussion_r109322111
X-GitHub-Login: MDeltaX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/bitcoin-core-generic.nix b/nixos/modules/services/blockchain/bitcoin-core-generic.nix
> @@ -0,0 +1,123 @@
> [...]
> +        type = types.package;
> +      };
> +
> +      user = mkOption {
> +         default = defaultUser;
> +         description = userDescription;
> +         type = types.str;
> +      };

I don't really get what you mean. You can set user with services.bitcoind.user or services.dashd.user
Static is only the default value.
