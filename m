From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] BItcoin and Electrum servers
Date: Thu, 24 Nov 2016 14:27:57 +0000
Message-ID: <20688.rc89506353@nixpkgs.nixlore.dev>
In-Reply-To: <20688.rc89505617@nixpkgs.nixlore.dev>
References: <20688@nixpkgs.nixlore.dev> <20688.rc89505617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20688#discussion_r89506353
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bitcoind.nix b/nixos/modules/services/misc/bitcoind.nix
> @@ -0,0 +1,113 @@
> [...]
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Whether to enable Bitcoin daemon";
> +      };
> +
> +      dataDir = mkOption {
> +        type = types.str;

Good call! Updated.
